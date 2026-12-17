import 'dart:convert';
import 'dart:io';

import 'package:remvibe_terminal/remvibe_terminal.dart';

import 'linux_pty_smoke_output.dart';

/// Real Linux/macOS PTY acceptance smoke. Runs Bash, not a simulated event source.
/// Execute on Ubuntu: dart run tool/term_02a_linux_live_smoke.dart
Future<void> main() async {
  if (!Platform.isLinux && !Platform.isMacOS) {
    throw UnsupportedError('Native PTY smoke requires Linux or macOS.');
  }
  final platform = Platform.isMacOS ? 'MACOS' : 'LINUX';
  final engine = RemVibeTerminal.currentPlatform();
  final service = TerminalSessionService.withEngine(
    engine: engine,
    maximumSessions: 4,
    maximumReplayBytes: 64 * 1024,
  );
  final subscriptions = <(TerminalSession, TerminalHandlerRegistration)>[];
  try {
    final first = service.newTerminal(
      commandLine: 'exec /bin/bash --noprofile --norc -i',
      columns: 80,
      rows: 24,
    );
    final second = service.newTerminal(
      commandLine: 'exec /bin/bash --noprofile --norc -i',
      columns: 80,
      rows: 24,
    );
    final firstTerminal = service.findTerminal(first.sessionId)!;
    final secondTerminal = service.findTerminal(second.sessionId)!;
    final observerA = _Capture();
    final observerMirror = _Capture();
    final observerB = _Capture();

    final a = firstTerminal.registerHandler(
      onTerminalStream: (_, e) => observerA.receive(e),
    );
    final mirror = firstTerminal.registerHandler(
      onTerminalStream: (_, e) => observerMirror.receive(e),
    );
    final b = secondTerminal.registerHandler(
      onTerminalStream: (_, e) => observerB.receive(e),
    );
    subscriptions.addAll([
      (firstTerminal, a),
      (firstTerminal, mirror),
      (secondTerminal, b),
    ]);

    first.write(utf8.encode('printf "RVTERM_REAL_LINUX_A\\n"\r'));
    second.write(utf8.encode('printf "RVTERM_REAL_LINUX_B\\n"\r'));
    await observerA.waitFor('RVTERM_REAL_LINUX_A');
    await observerMirror.waitFor('RVTERM_REAL_LINUX_A');
    await observerB.waitFor('RVTERM_REAL_LINUX_B');
    if (first.processId == second.processId) {
      throw StateError('Distinct PTYs unexpectedly share one PID.');
    }
    print('$platform TWO PTYS / TWO VIEWERS ONE PTY PASS');

    // A service launch without TERM must still provide a usable PTY type.
    // Run with env -u TERM to exercise the default; preserve explicit values.
    final inheritedTerm = Platform.environment['TERM'];
    final expectedTerm = inheritedTerm == null || inheritedTerm.isEmpty
        ? 'xterm-256color'
        : inheritedTerm;
    first.write(utf8.encode('printf "RVTERM_TERM=%s\\n" "\$TERM"\r'));
    await observerA.waitFor('RVTERM_TERM=$expectedTerm');
    print('$platform PTY TERM=$expectedTerm PASS');
    if (expectedTerm == 'xterm-256color') {
      first.write(utf8.encode('clear; printf "\\nRVTERM_CLEAR_EXIT=%s\\n" "\$?"\r'));
      await observerA.waitFor('RVTERM_CLEAR_EXIT=0');
      print('$platform PTY CLEAR EXIT 0 PASS');
    }

    // Each controlling attachment is separate from any observer registration.
    first.write(utf8.encode('echo RVTERM_PID=\$\$\r'));
    await observerA.waitFor('RVTERM_PID=${first.processId}');
    await observerMirror.waitFor('RVTERM_PID=${first.processId}');
    print('$platform NATIVE CHILD PID PASS');

    first.resize(columns: 101, rows: 39);
    first.write(utf8.encode('stty size\r'));
    await observerA.waitFor('39 101');
    print('$platform PTY RESIZE PASS');

    // Unregistering the mirror does not stop output or the OS process.
    await firstTerminal.unregisterHandler(mirror);
    subscriptions.removeWhere((pair) => identical(pair.$2, mirror));
    final mirrorSnapshot = observerMirror.text;
    first.write(utf8.encode('echo RVTERM_AFTER_UNREGISTER\r'));
    await observerA.waitFor('RVTERM_AFTER_UNREGISTER');
    if (observerMirror.text != mirrorSnapshot) {
      throw StateError('Unregistered mirror received further output.');
    }
    if (!service.contains(first.sessionId)) {
      throw StateError('Unregister terminated the real PTY.');
    }
    print('$platform OBSERVER UNREGISTER ISOLATION PASS');

    // Detached output must continue being collected and replayed.
    final before = first.processId;
    first.write(utf8.encode(
      'sh -c \'sleep 0.3; echo RVTERM_DETACHED_OUTPUT\'\r',
    ));
    await first.detach();
    await Future<void>.delayed(const Duration(milliseconds: 650));
    final reattached = service.attach(first.sessionId);
    if (reattached.processId != before) {
      throw StateError('Reattach changed shell PID.');
    }
    final lateViewer = _Capture();
    final lateToken = firstTerminal.registerHandler(
      onTerminalStream: (_, e) => lateViewer.receive(e),
    );
    subscriptions.add((firstTerminal, lateToken));
    await lateViewer.waitFor('RVTERM_DETACHED_OUTPUT');
    print('$platform DETACHED OUTPUT / REPLAY / SAME PID PASS');

    reattached.write(utf8.encode('sleep 20\r'));
    await Future<void>.delayed(const Duration(milliseconds: 200));
    reattached.interrupt();
    reattached.write(utf8.encode('echo RVTERM_AFTER_CTRL_C\r'));
    await observerA.waitFor('RVTERM_AFTER_CTRL_C',
        timeout: const Duration(seconds: 6));
    print('$platform CTRL+C / FOREGROUND SIGNAL PASS');

    reattached.write(utf8.encode('exit 7\r'));
    final code = await reattached.exitCode.timeout(
      const Duration(seconds: 8),
    );
    if (code != 7) {
      throw StateError('Expected Bash exit code 7, got $code.');
    }
    print('$platform NATURAL EXIT CODE 7 PASS');

    await second.terminate();
    print('REAL $platform PTY / MULTI-HANDLER SMOKE PASS');
  } finally {
    for (final (terminal, token) in subscriptions) {
      await terminal.unregisterHandler(token);
    }
    await service.close();
    await engine.close();
  }
}

final class _Capture {
  final StringBuffer _received = StringBuffer();

  String get text => _received.toString();

  void receive(TerminalStreamEvent event) {
    if (event.isGap) {
      // A bounded replay history may legitimately report an old gap.
      return;
    }
    _received.write(latin1.decode(event.bytes));
  }

  Future<void> waitFor(
    String value, {
    Duration timeout = const Duration(seconds: 8),
  }) async {
    final until = DateTime.now().add(timeout);
    while (!hasExecutedPtyOutputLine(text, value)) {
      if (DateTime.now().isAfter(until)) {
        throw StateError('Timeout waiting for $value. '
            '${describePtyOutputTail(text)}');
      }
      await Future<void>.delayed(const Duration(milliseconds: 25));
    }
  }
}
