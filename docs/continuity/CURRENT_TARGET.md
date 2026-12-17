# Current target — remvibe_terminal

## 2026-12-17 — POSIX service PTY TERM default

Operator reported `clear` failing with TERM unset in Linux systemd and macOS
launchd Update Center Client remote terminals and explicitly approved a common
Terminal correction. The native POSIX backend now sets TERM=xterm-256color
for missing or empty inherited TERM, via exec of env into the existing shell.
Explicit TERM is preserved; no parent environment mutation, PID, FFI/ABI,
Windows ConPTY, service-unit or networking changes. The existing real PTY
smoke checks the effective TERM and clear exit 0 for xterm-256color.
Isolated Linux native C++17 test PASS for unset, empty and explicit vt100:
correct TERM, true shell PID, exit code 7, unchanged parent environment and
clear exit 0 for the fallback. macOS and Ubuntu compiled Dart/runtime
product acceptance remain pending. No existing Client binaries
or services replaced. Distribute with the planned common Deployment
integration rather than a separate platform release.


## Ubuntu main synchronization + local cleanup — ACCEPTED (2026-11-21)

**Operator Ubuntu execution:** at `/home/remvibe-admin/development/projects/remvibe_terminal`, `fetch --prune` removed stale remote-tracking feature refs and fast-forwarded clean local `main` from `cb0c1b8` to `c36ac4c75787a41829951dada9d6606fb9254dd8`. Exact remote `origin/main` was checked before update. Local `feature/term-02a-linux-pty` at `e415608` was verified an ancestor of `origin/main` and safely removed with `git branch -d`. Final operator status: `## main...origin/main`, no changes, no local feature branches, no stashes. **Ubuntu core local cleanup PASS.**

**Preserved boundaries:** the separate divergent remote branch `docs/term-01a-windows-acceptance` remains intentionally unmodified; GitHub core main and that one docs branch remain. No native runtime/code change, releases, new CI/runtime acceptance, installer, Networking, Update Center or SCM changes. The Flutter Ubuntu generated runner files are owned by the separate Flutter repository; see its cleanup acceptance.

## Merge + branch cleanup — ACCEPTED (2026-11-21)

**Operator Windows acceptance:** at `D:\Projects\remvibe_terminal`, the repo was fast-forwarded to `main` commit `cb0c1b829ac814b452b1c8ee748680a363406ed1` and confirmed clean with `## main...origin/main`. Merge [PR #1](https://github.com/nusretm/remvibe_terminal/pull/1) preserved commit history and the Flutter consumer's pinned `e415608878daaa16b0d0ba1eaab3a2c272f3fe4b` ancestor. **Remote branch cleanup PASS:** operator-deleted all nine previously merged core feature/fix branch refs via `git push --force-with-lease` and GitHub branch listing independently confirmed only `main` and `docs/term-01a-windows-acceptance` remain. **Windows local cleanup PASS:** a second preflight verified every target local branch was already absent or an ancestor of `main`; all remaining targeted local refs deleted via `git branch -d`. Final Windows output confirmed only local `main`, remote `origin/main` plus preserved `origin/docs/term-01a-windows-acceptance`; clean worktree.

**Protected Windows work:** two named stashes remain untouched: `Windows IDE generated files before main sync` and `Windows local files before terminal main consolidation`. The existing divergent `docs/term-01a-windows-acceptance` remote branch was deliberately **not deleted or merged**, because it has unmerged historical commits (previously checked to be 8 commits ahead of its merge base). No release/publication, production runtime, SCM, Update Center, Networking or native shell changes. The Ubuntu operator's untracked/generated files and stash were not modified. This documents successful **Windows+GitHub branch cleanup**, not an unverified Ubuntu-local branch cleanup.

## Main consolidation and cleanup handoff — 2026-11-21

**MERGED:** [PR #1](https://github.com/nusretm/remvibe_terminal/pull/1) merged to `main` using a real merge commit `a687e9993b4d32a340c3b0e7155e5be99b21c0c9` (not squash). Accepted Windows ConPTY, TERM-01G-B, and Ubuntu TERM-02A terminal core are integrated, with the full feature history retained. GitHub PR is closed/merged and feature branch source is a strict ancestor of `main`.

**Critical dependency preserved:** the Ubuntu-tested native core commit `e415608878daaa16b0d0ba1eaab3a2c272f3fe4b`, pinned by `nusretm/remvibe_terminal_flutter`, was verified reachable from `main` before merging the consumer.

**Acceptance:** operator Ubuntu `dart analyze` clean, 35/35 tests PASS, native multi-Bash smoke PASS; Windows real ConPTY scoped acceptance previously recorded. No separate CI checks reported on feature HEAD. No post-merge runtime code change, new release, package publication, Update Center, SCM or Networking changes.

**Historical cleanup handoff (now completed):** at merge time the connected GitHub actions did not support remote-ref deletion, so authenticated operator Git CLI cleanup was planned. Later Windows operator remote cleanup and Ubuntu local cleanup both passed, as documented above. All local branches were ancestry-checked before deletion; unreviewed worktrees, generated files and stashes were preserved.

### TERM-02B consumer integration result — Ubuntu real Flutter Bash GUI verified (2026-11-21)

The separate consumer repository `nusretm/remvibe_terminal_flutter` on branch `feature/term-02b-flutter-linux-real-pty` at operator-tested source `8b745ab105b8c6733f8f532be6ea175ddb9ec3dc` pins this core's **already Ubuntu-verified runtime commit** `e415608878daaa16b0d0ba1eaab3a2c272f3fe4b`. Operator's Flutter root analyzer clean, **13/13 tests PASS**; example analyzer clean, **1/1 test PASS**; Linux x64 Debug build **PASS**; actual two-pane Bash GUI and filesystem commands confirmed by screenshot, and operator reports all attempted interactions working. Functional TERM-02B Ubuntu verification **PASS at the tested scope**. Screenshot right viewer also displayed a **sequence-gap/incomplete-history warning**; note separately rather than silently claiming entire historical replay was gap-free. No core code/runtime, SCM, Update Center, Networking, merge, release or cleanup actions were authorized by this acceptance. The consumer's continuity file `docs/continuity/TERM_02B_LINUX_REAL_GUI.md` owns detailed GUI evidence.


## TERM-02A Ubuntu native Linux PTY — technical gate PASS (2026-11-21)

**Operator-provided execution evidence:** at exact core HEAD `e415608878daaa16b0d0ba1eaab3a2c272f3fe4b`, `bash tool/verify_linux.sh` exited **0** on `remvibe-ci-ubuntu`. `dart pub get` PASS (root + example), `dart analyze --fatal-infos` PASS (no issues), and `dart test` **35/35 PASS**. Real two-Bash multi-handler smoke PASS: independent PTYs, two watchers of first PTY, shell PID, resize/stty, watcher unregister without process death, detached output replay and same-PID reattach, Ctrl+C, natural exit code 7. Final line: `TERM-02A LINUX DART/NATIVE CHECK PASS (GUI still separate)`. This establishes the **core technical acceptance gate** only; TERM-02B Flutter real-shell GUI still requires separate Ubuntu verification and operator acceptance. The accepted Windows ConPTY baseline remains unchanged. No merge/release/cleanup.

**Scope:** operator authorized only independent native Linux PTY development and testing in this core repository. `feature/term-02a-linux-pty` branches from `aca8f283fb58be4ce399e851c0fab7f214869687` and preserves accepted Windows ConPTY. C++ openpty with supervised child and true shell exit status, Dart FFI/Native Assets, shared terminal service, multi-handler observation and bounded replay now pass the actual Ubuntu technical gate at `e415608...`. Earlier failed assertions and analyzer results are retained chronologically in `TERM_02A_LINUX_PTY.md`; they are superseded by **35/35 Dart tests and real dual-PTY smoke PASS**. TERM-02B Flutter GUI acceptance remains pending. No additional clones/worktrees, Update Center/SCM changes, remote adapters, main merge, release or cleanup.

**TERM-01G-B: Windows technical tests PASS (27/27 root, live dual-PTY smoke, 8/8 Flutter); operator GUI verification and scoped local TERM-01G-B acceptance PASS. Next proposed checkpoint: TERM-01G-C (separate approval required).**

**Binding scope and change-control:** `docs/continuity/PROJECT_RESPONSIBILITIES.md`.
**TERM-01G design and separate acceptance gate:** `docs/continuity/TERM_01G_MULTI_HANDLER_CONTRACT.md`.
`remvibe_terminal` owns only independent local terminal capability, its
session/handler contracts and terminal-specific native build. It does NOT
own `TerminalHandlerRemote`, Networking, Fleet, Server/Client/Console
routing, permissions, cross-device delivery, notifications, SCM services
or app installation/update logic. These belong to consuming projects.
**Do not implement an out-of-scope responsibility without a written plan
and explicit operator acceptance of the proposed scope and correct owner.**
Design discussion is not implementation permission; verification is not
merge/release/deploy permission.

### Most recent TERM-01G-B operator verification (2026-11-21)

At isolated `D:\Projects\remvibe_terminal_term_01g_verify`,
commit `49f6e821142127692ed402ea01f8366b0fb6e8c6`:
native Debug DLL PASS; root Dart analyzer clean; **27/27 root tests PASS**;
actual two-PTY/two-viewers ConPTY smoke PASS, including unregister isolation,
detached output and same-PID reattach; Flutter analyzer clean;
**8/8 Flutter tests PASS**; Windows Debug EXE built/started.
Operator clarified that `Lost connection to device` appears whenever the
main window is closed directly rather than quitting Flutter CLI with `q`;
this observed debugger disconnection is not treated as an application crash.
Operator verified multiple terminal creation, detach and session-list
selection work in the Windows Debug UI. These **TERM-01G-B local behaviors
are accepted**, without extending acceptance to simultaneous Flutter panes.
The historical first-run failure summary further below is superseded by this
successful rerun. See `TERM_01G_B_IMPLEMENTATION.md` for exact evidence.
Do not merge/release/clean up or touch Update Center/SCM.

### Current source and verification (as of 2026-11-21)

**Current feature branch:** `feature/term-01g-local-multi-handler`, branched
from approved TERM-01F head `abb8886797cbce2102b86a378867b40777c16eb2`.
TERM-01G-A's API and backpressure contract is frozen in
`TERM_01G_MULTI_HANDLER_CONTRACT.md`; TERM-01G-B's new source, test
coverage and completed Windows technical gate are recorded in
`TERM_01G_B_IMPLEMENTATION.md`. The first Windows attempt stopped on an
outdated missing-DLL exception test assertion (26 pass / 1 fail); that
assertion was corrected without changing native DLL loading. The second
attempt passed all 27 root tests, the live dual-PTY smoke and all 8 Flutter
tests. Operator later verified real Flutter GUI terminal creation, detach,
and session selection: scoped TERM-01G-B acceptance PASS. TERM-01G-C widget
extraction remains a separate approval and acceptance checkpoint.

**Historical note:** The original TERM-01F implementation/status statements
below describe the base branch. They must not be mistaken for the
current TERM-01G-B source status.

- Working feature branch: `feature/term-01f-session-service`. No main
  merge/PR acceptance/release. Earlier sections below are chronological,
  not necessarily the newest API or status; this summary takes precedence
  for current decisions.
- `TerminalSessionPool` was renamed to `TerminalSessionService`; explicit
  singleton registration, `TerminalSessionService().items`,
  `newTerminal(...)`, `itemsChanged` and original single attachment per
  native session are implemented.
- Windows operator run after rename: native Debug DLL built, root
  `dart analyze --fatal-infos` clean, **9 root Dart tests passed**,
  `flutter analyze` clean, **8 Flutter tests passed**, Windows Debug
  executable built and launched. Operator confirmed local multi-session
  detach and terminal selection in prior interactive run; this does
  not constitute complete TERM-01F/01G product acceptance.
- Last launcher output ended with `Lost connection to device`; cause
  remains unverified. Do not infer a crash from that line alone.
- TERM-01E Native Assets CLI auto-bundling and ordered manual DLL search
  paths passed actual Windows verification.
- TERM-01G-B feature source now has independent
  `terminal.registerHandler/unregisterHandler`, typed
  `onTerminalState`/`onTerminalStream` events, multiple watchers per PTY,
  `TerminalHandler` and `TerminalHandlerLocal`. New root unit tests and the
  real Windows dual-PTY smoke have **PASSED technical verification** on the
  TERM-01G-B source; operator GUI acceptance for tested local operations is
  now confirmed. Parallel Flutter panes remain unimplemented.
  Neutral `RemVibeTerminalWidget(handler: ...)` and separate Flutter package
  remain planned under TERM-01G-C.
- Current example has one visible xterm widget at a time. The target is
  to verify two side-by-side native terminals, then two simultaneous
  viewers of one PTY. xterm state is per widget/pane; output capture is
  per terminal and must continue while no view is selected.
- `selected` belongs to each Console/viewer, not the global Client
  `TerminalSessionService`. Console may use the terminal package to
  create local terminals; an Update Center-supplied remote handler can
  use the same viewer, but the concrete remote implementation must
  live only in Update Center.
- Multi-Console remote watch, authorization, event transport and user
  notifications are NOT authorized for implementation in this repository.
- A terminal's command state `busy/idle/unknown` is independent from
  connection/viewer state. No automatic trustworthy command completion
  detection yet; output silence cannot imply idle. The existing
  detached IDLE=10m/UNKNOWN=30m/RUNNING-exempt rule remains as-is
  pending a separately verified activity classifier.

### Follow-on gates (TERM-01G-A/B source committed; no product acceptance)

1. TERM-01G-A: Contract recorded and frozen on the dedicated feature branch.
2. TERM-01G-B: Windows test and real dual-PTY smoke PASS, operator GUI
   verification PASS for multi-session create/detach/session selection;
   no merge or release authorization.
3. Extract `RemVibeTerminalWidget` into a standalone Flutter package
   only in an accepted packaging checkpoint; no Flutter import in core.
4. Verify analyzer, all prior tests, real Windows ConPTY and dual-pane
   interaction, then seek operator product acceptance.
5. If/when Update Center is unfrozen by the operator, plan and approve
   `TerminalHandlerRemote` and remote multi-Console delivery separately
   in that consumer repo.

---

**TERM-01F — TerminalSessionService singleton and items API [in_progress; no product acceptance]**

Local checkout: `D:\Projects\remvibe_terminal`.

## Delivery

- Preserve existing native ConPTY behavior and Dart FFI public session methods.
- Replace the Windows-specific Dart engine field with a small internal backend
  interface, without implementing Linux/macOS prematurely.
- Windows library path defaults to the DLL beside the caller executable;
  Client bundle integration is a later consumer responsibility.
- Preserve existing `example/windows_terminal_smoke.dart`.
- Make `example/` itself a Flutter Windows app using `xterm2` for rendering.
- Connect actual keyboard input, UTF-8/ANSI/VT output, terminal resize,
  PowerShell/CMD selection, Ctrl+C, exit and resource cleanup.
- Supply `tool/run_flutter_example_debug.ps1` to build native Debug DLL,
  generate Flutter Windows runner in the same example project and start Debug.

## Evidence/status

- Baseline `main`: `5d7359a025ad3b24346c95b290bea439789522d0`.
- Previous operator Windows headless tests: MSVC Release PASS, CTest 1/1 PASS,
  Dart analyzer PASS, Dart tests 2/2 PASS and real PowerShell smoke PASS.
- These are standalone technical checks, not actual product acceptance.
- First operator Windows Debug attempt: native DLL Debug build PASS;
  Flutter project creation/dependency resolution PASS; Flutter analyzer FAILED
  on duplicate `_` callback parameters and missing `flutter_lints` package.
- Both initial analyzer source issues were corrected. Subsequent operator
  run: native Debug DLL built, 3 resize tests passed, Flutter Debug EXE built
  and started; operator confirmed long selection, resize and cursor placement
  behaved correctly. These observations are not product acceptance.
- No Fleet/Networking integration, service mutation, release, merge or cleanup.

Next step: launch `tool/run_flutter_example_debug.ps1` from a Windows PowerShell,
fix any observed compile/runtime/interaction failures, then review the
working Flutter terminal before any acceptance decision.

## Active correction: selection and resize (2026-11-20)

- Operator ran the Flutter Windows Debug example successfully and observed a
  working interactive PowerShell view. This does not close the checkpoint.
- Long drag selection in xterm2 5.5.0 shifted its origin as the scrollback
  viewport advanced, limiting selection to roughly visible rows. A small
  example-only stable-buffer-anchor selection controller was implemented.
- The old direct `onResize -> native resize` call was replaced in the example
  with a latest-wins coordinator. During an active settling cycle the newest
  requested size is **retained**, not ignored, and is applied after settling.
- Settling is inferred from no output/cursor movement for 250 ms, bounded by
  1 s under sustained output. Input continues and output is never blocked.
  This is a heuristic, not an OS redraw-completion acknowledgement.
- Added deterministic timer tests for multiple pending resize requests,
  continuous output and no-op identical size.
- Prior fixes were subsequently tried in the real Flutter Debug window;
  operator reports selection, resize and cursor placement working. New
  clipboard interactions still require an actual Windows Debug trial.
- Keep original ConPTY engine, native ABI and existing headless smoke unchanged.
- No acceptance, PR merge, deployment, SCM edits or legacy repo writes.

Next: run `tool/run_flutter_example_debug.ps1` on Windows, then drag-select
from hundreds of rows above the viewport down through the end of output.
Repeat fast window resize during idle prompt and long-running output.

## Operator observation and TERM-01C (2026-11-20)

- Operator reports the corrected long scrollback selection, resize and cursor
  placement work well in the real Flutter Windows Debug window.
- Latest Debug run: MSVC native Debug DLL PASS; `flutter analyze
  --no-fatal-infos` produced 9 informational CLI `print` lints;
  resize coordinator tests 3/3 PASS; Flutter Windows Debug EXE built and
  started. The terminal connection subsequently ended (`Lost connection to
  device`), with no verified cause in the supplied output.
- Operator requested: right-click with an active selection copies to clipboard,
  clears selection and scrolls to actual cursor; right-click without a
  selection requests confirmation and performs sequential per-character paste
  to preserve multiline PowerShell/CMD behavior.
- Implementation is isolated to `example/lib/`: existing xterm2
  pinned-selection/resize logic retained, callback-based clipboard workflow
  added, and multi-line sender provides UTF-8 character-by-character PTY
  writes with normalized CRLF/LF/CR into one Enter.
- The independent Dart CLI smoke now writes to `stdout.writeln`, avoiding
  Flutter-only `debugPrint`, and Debug launcher restores strict
  `flutter analyze` with focused paste-sender tests.
- Code is pushed to the independent `feature/term-01c-right-click-clipboard`
  branch. No merge, release, SCM modification, legacy edits or product
  acceptance.
- Actual Windows Debug build and user verification of the right-click
  workflow are **pending**. Preserve TERM-01B as `in_progress`.

Next: operator pulls the TERM-01C feature branch, runs the Debug launcher,
and checks long-selection right-click copy/scroll, cancelled paste, Unicode
multiline paste, and paste/session interruption.


## Operator acceptance evidence vs new implementation

- Windows operator confirmed the prior TERM-01C terminal's long scrollback
  selection, resize, cursor position, right-click copy and confirmed paste
  behave as expected. In the last supplied Windows run, native Debug DLL
  build PASS, Flutter analyzer clean, seven Flutter tests PASS, and Windows
  Debug EXE build PASS. Output ending with "Lost connection to device" alone
  does not prove a crash; no cause was established.
- These are scoped observable behaviors and technical evidence, NOT full
  product acceptance.

## TERM-01D development

- Added a plain-Dart TerminalSessionPool under lib/src/session. This host
  registry owns actual native sessions independently of Flutter, with
  create/list/attach/detach/terminate, live sequence IDs, bounded replay
  (64 KiB default) and normal exit/cleanup.
- Maximum four local sessions by default. Automatically expire detached IDLE
  sessions after 10 minutes, detached UNKNOWN sessions after 30 minutes;
  RUNNING detached commands are exempt when authoritative application code
  marks activity. It is not inferred from raw output.
- Extracted the known working terminal UI into the portable five-file
  example/lib/terminal_widget/ directory. It accepts a
  TerminalSessionBinding/TerminalSessionProvider interface that a remote
  Update Center Console transport adapter can implement.
- The example local provider uses the new pool and exposes New, Sessions,
  Detach, Reattach and Terminate. Tab closure never calls destructive
  termination. Output is sequenced and reconnect replay is bounded; history
  truncation is signaled, not hidden.
- Retained xterm2 stable selection, copy/paste confirmation, UTF-8 paced input
  and latest-wins ConPTY resize. Remote async resize ACKs are serialized.
- Added host registry tests and async resize test; current Windows Debug
  launcher checks the host tests and existing Flutter tests.
- No actual authenticated Server/Client/Console remote adapter was built.
  Authorization, device ownership, broker session references and network
  reconnect routing stay in Update Center application services. Do not
  confuse local host registry with the existing remote broker.
- Source changes only on feature/term-01d-widget-session-pool. No merge,
  release, native SCM changes, legacy repo edits or acceptance.
- New code has NOT yet been built or exercised on operator Windows; local
  ConPTY / Flutter multi-session verification is the next gate.

## Next verification

Pull feature/term-01d-widget-session-pool and run
tool/run_flutter_example_debug.ps1. Use the GUI to open PowerShell and CMD,
detach/re-attach each, inspect the live Sessions list and retained output,
terminate only one, and verify the other survives. Exercise long selection,
copy/paste, window resize and command exit again. Only after this can the
Console transport adapter be added in the separate Update Center repo.

## TERM-01E — Automatic Windows ConPTY DLL packaging (2026-11-20)

- Operator requested SQLite-style `dart build cli` distribution where
  the Windows terminal DLL is automatically built and included under
  `bundle/lib`, without custom Client scripts copying DLLs.
- Separate branch `feature/term-01e-native-assets-cli` extends the
  still-unmerged TERM-01D branch; no merge or deployment.
- Added `hook/build.dart` using the Dart 3.10+ hooks/code_assets/
  native_toolchain_c APIs. The same existing C++ ConPTY source is compiled
  as a Windows x64 dynamically bundled code asset.
- `RemVibeTerminal.windows()` and `currentPlatform()` default to eight
  `@Native` bindings addressed by the hook's shared asset ID.
  Explicit `libraryPath` override remains intact for current Flutter Debug
  and real ConPTY standalone smoke workflows.
- Added a standalone CLI consumer smoke and PowerShell verifier:
  `tool/verify_native_assets_cli.ps1`. It invokes `dart build cli`, checks
  `bundle/bin/main.exe` and `bundle/lib/remvibe_terminal_windows.dll`,
  then runs the compiled EXE and a real PowerShell/ConPTY marker without any
  explicit DLL path.
- SDK requirement updated to Dart >=3.10.0. Windows MSVC/SDK required
  for building the native code on the CI or developer machine.
- Native ABI/CMake/native C++ source unchanged; portable widget, session pool,
  earlier selection/resize/clipboard behavior not modified.
- Operator Windows run verified the real Native Assets hook and CLI bundle:
  `bundle/bin/main.exe` and `bundle/lib/remvibe_terminal_windows.dll` were
  generated automatically, and the executable produced
  `REMVIBE_TERMINAL_CLI_NATIVE_ASSET_PASS` and
  `TERM-01E WINDOWS CLI NATIVE ASSETS BUNDLE PASS`. No manual DLL copy.
  Full checkpoint acceptance remains open for the multi-path enhancement.
- Previous TERM-01D portable widget/multi-session acceptance is still pending
  and must not be conflated with this packaging checkpoint.
- Do not touch the frozen Update Center repository, live SCM services,
  installed Client/Server or Console.

Next step: run `tool/verify_native_assets_cli.ps1` from the
`feature/term-01e-native-assets-cli` checkout on Windows. Inspect its
output, resolve any actual compiler/bundling/runtime failures, and obtain
operator acceptance before merging or integrating into Update Center.

## TERM-01E additional native DLL search paths (2026-11-21)

- Operator requested RemVibe Networking-style flexible DLL resolution for
  different installation layouts, without losing the proven Native Assets
  packaging path.
- Branch `feature/term-01e-library-search-paths` extends the unmerged
  `feature/term-01e-native-assets-cli` work; main remains unchanged.
- Added `libraryPaths: List<String>` and `searchDirectories: List<String>`
  parameters to `RemVibeTerminal.windows()` and `currentPlatform()`.
  Existing singular `libraryPath:` remains supported and is tried first.
- Resolution order: singular exact path, ordered exact list, then the
  DLL filename under each specified search directory. Duplicate paths are
  skipped. Missing, unloadable and missing-export DLLs are skipped in favor
  of later candidates; exhausted candidate lists throw a typed
  `TerminalNativeLibraryLoadException` with path-by-path failures.
- No manually supplied paths -> original `@Native` bundled code-asset route;
  this keeps the successful `dart build cli` consumer untouched.
  Explicit/manual search never silently falls back to an unrequested asset.
- Added six focused unit tests for ordering, deduplication, immutability,
  invalid inputs and Windows typed failure. Extended the isolated CLI
  verifier: default Native Assets, multiple candidate paths including a
  corrupt DLL, and multiple search directories. The native symbol mappings
  and C++ engine are unchanged.
- Operator executed six native DLL resolution tests on Windows: 6/6 PASS.
  CLI bundle rebuilt successfully (DLL included in bundle/lib without
  manual copy) and compiled EXE launched real PowerShell/ConPTY in three
  modes: auto Native Assets, ordered paths including a corrupt DLL, and
  multiple search directories. All three runtime PASS markers were observed.
  This closes TERM-01E CLI technical verification, NOT product approval.
- No updates to frozen Update Center repository, installed SCM services,
  Console remote adapter, CI runner or any real deployment.

Next: on Windows, fetch and switch to
`feature/term-01e-library-search-paths`, then run
`tool/verify_native_assets_cli.ps1`. Require the original Native Asset
PASS plus both multi-path and search-directory PASS markers before asking
for acceptance. No PR/merge/cleanup without operator approval.

## TERM-01E latest operator result — Windows CLI PASS (2026-11-21)

- Source branch: `feature/term-01e-library-search-paths`.
- `tool/verify_native_assets_cli.ps1`: completed without error.
- Dart DLL-path tests: **6/6 PASS**.
- `dart build cli`: **PASS**, generated `bundle/bin/main.exe`.
- Native asset: `bundle/lib/remvibe_terminal_windows.dll` generated.
- Actual compiled EXE + PowerShell/ConPTY:
  - `REMVIBE_TERMINAL_CLI_NATIVE_ASSET_PASS`
  - `REMVIBE_TERMINAL_MULTI_PATH_FALLBACK_PASS`
  - `REMVIBE_TERMINAL_SEARCH_DIRECTORIES_PASS`
  - `TERM-01E WINDOWS CLI NATIVE ASSETS BUNDLE PASS`
  - `TERM-01E WINDOWS NATIVE LIBRARY MULTI-PATH PASS`
- TERM-01E Windows CLI **technical verification PASS**.
  No operator product/release acceptance, PR/merge or deployment authorized.
- The prior TERM-01D Flutter multi-session widget and detach/reattach
  functionality remain unverified in the live Windows example; that
  interactive checkpoint is the next practical acceptance target.
- Frozen Update Center repo and running SCM services unchanged.

## TERM-01D latest operator interactive evidence (2026-11-21)

- Operator Windows Debug run: native DLL Debug build PASS, root Dart analyzer
  clean, seven root Dart tests PASS, Flutter analyzer clean, eight Flutter
  tests PASS and Windows Debug EXE built/launched.
- Operator explicitly confirmed **multiple terminal detach and session
  selection work** in the real Flutter UI. These are accepted observed
  behaviors, not blanket product acceptance for all TERM-01D features.
- Output ended with `Lost connection to device`, but its cause was not
  established; do not treat it alone as proof of a crash.
- TERM-01E automated native bundling and DLL multi-path verification remain
  technically PASS. No further native packaging work required for this
  checkpoint.

## TERM-01F — TerminalSessionService API (2026-11-21)

- Operator requested renaming `TerminalSessionPool` to
  `TerminalSessionService`, exposing `items` and `newTerminal(...)`,
  and evaluating a process-level singleton.
- New code on `feature/term-01f-session-service`, based on the latest
  `feature/term-01e-library-search-paths`. No main merge.
- Renamed source to `lib/src/session/terminal_session_service.dart` and
  test to `test/terminal_session_service_test.dart`; removed old files,
  updated public export, example local provider and Debug script.
- New `TerminalSessionService()` is a **registered singleton accessor**
  inside one Dart isolate, not an implicit constructor. The Client creates
  `.withEngine(engine:...)` then calls `register(service)`. Accessing
  before registration or trying to register a second live instance throws.
  Tests can build independent `.withFactory` instances without registration.
- `items` returns immutable up-to-date `HostedTerminalInfo` snapshots,
  `itemsChanged` streams lifecycle/activity updates; neither exposes
  native session ownership or networking to the UI.
- `newTerminal(...)` creates a native PTY; `attach(sessionId)` reuses an
  existing detached session; `detach()` preserves it; terminate is explicit.
  Existing output replay (bounded), idle/running/unknown policy and limits
  remain unchanged.
- Each Flutter widget owns a separate xterm2 Terminal state. Existing example
  displays only one current widget at a time; multiple native processes may
  run detached. Recreating a widget replays bounded raw output; full screen
  restoration across long detach is NOT guaranteed.
- No changes to C++ ABI, Native Assets hook, Update Center, Server/Client
  SCM runtime or real Console remote adapter.
- Added service singleton/immutable snapshots/itemsChanged tests. **No real
  Windows analyzer, tests or Flutter interaction run yet for this refactor.**

Next: run `tool/run_flutter_example_debug.ps1` from
`feature/term-01f-session-service`; require root analyzer, nine Dart
service tests, Flutter analyzer/tests and the real interactive multi-session
detach/attach selection check. Do not merge or clean up until explicit
operator acceptance.

### Local checkout correction — 2026-11-21

Operator reaffirmed the **no parallel worktree / no per-checkpoint local project directories** rule. Our one-off `D:\Projects\remvibe_terminal_term_01g_verify` workaround was contrary to the agreed workflow. Future Windows development and verification must use the existing `D:\Projects\remvibe_terminal` checkout and ordinary branches. A nonempty status must be inspected instead of creating a new worktree. The disposable verification folder is pending carefully reviewed removal by the operator; existing `example/` generated files in the original checkout must not be touched without authorization. See `AGENTS.md`.

### Actual Ubuntu Dart gate — first operator run (2026-11-21)

- Operator's existing single Ubuntu checkout at `/home/remvibe-admin/development/projects/remvibe_terminal` was on `feature/term-02a-linux-pty`, HEAD `c25620720276af3a9a25baf23172d4dbf235478f`, **clean Git status**. No new worktree or clone was used.
- Initial terminal window closed after a shell block using `set -e`; this was not evidence of PTY crash. Running `bash tool/verify_linux.sh > /tmp/remvibe-term-02a-linux.log 2>&1` from an interactive shell without `set -e` correctly preserved the window and captured an exit code.
- `dart pub get`: **PASS** (root + example). `dart analyze --fatal-infos`: **PASS, No issues found**. `dart test`: **29 passed, 1 failed**. The one failing test, `Linux native PTY starts actual shell, emits output and exits`, did launch a **real Linux interactive shell** and successfully executed `echo RVTERM_LINUX_TEST_SUCCESS`; captured output was `echo RVTERM_LINUX_TEST_SUCCESS\n$ RVTERM_LINUX_TEST_SUCCESS\n$` (presentation normalized). Failure was only the test's overly strict exact `\r\nRVTERM_LINUX_TEST_SUCCESS\r\n` expectation, which excluded LF-only and prompt-prefixed output.
- Test adjusted in commit `4c88512d2b035593ae3eb10727c544d4e7aaa827` to recognize an actual **complete executed output line**, optionally preceded by a Bash prompt, with either LF or CRLF. The real multi-handler smoke also used overly strict Windows-style line boundaries; commit `1cd2c83230503ff56f66fc7f05b4243426ed0ad0` aligns its output checks and avoids counting echoed commands as executed output.
- **Both reruns PENDING**: Do not report `dart test` PASS or full native multi-handler smoke PASS until the operator executes the new HEAD. The Flutter Linux real Bash GUI gate is also still PENDING.
- No production/native backend code was modified by these two fixes; only Dart test/smoke assertions changed. Preserve accepted Windows ConPTY and Flutter viewer branches; no merge, deployment, publication, SCM or Update Center changes.
