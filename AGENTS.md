# react-native

React Native for iOS 6.1.3 on armv7, built by xmake with revenant (`REVENANT_PATH`). Docs: `docs/`.

## Build and check

- Host tests: `xmake test -P .` with `REVENANT_PATH` naming a revenant checkout. Before them `xmake show -P .` must print
  `plat: macosx`, else `xmake f -P . -c`. `nothing to test` with exit 0 is not a pass.
- Device tests: `xmake f -P . --tests=device` on the phone.
- Before every push, the host tests pass.

## Layout

- The repository root is the React Native component: `src/`, `tools/`, `rules/`, `tests/`, `examples/`, `packages/`, `docs/`.
- Third-party code is a package, `packages/<letter>/<name>/`, pinned by url and commit or checksum.
- A package of this repository is requested as `react-native@<name>`; a package revenant owns is `revenant@<name>`; a
  toolchain package is `toolchain@<name>`.

## Code

- Source files carry no comments, except licence notices and lines a tool reads.
- Fix the cause where it is: no stubs, hard-coded answers, special cases for one test, silenced errors or loosened checks.
- Reuse open-source code only under MIT, BSD, Apache-2.0, zlib or public domain, with its licence in `LICENSES/` and
  `REUSE.toml`.

## Git

- No rebase, amend, reset, stash or force push. Commit messages are in English.
- A branch is short-lived: merged or deleted, local and remote, with its worktree, in one step.
- Nothing personal or secret is committed. Tracked files hold no path of this machine.
