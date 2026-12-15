# react-native

React Native 0.86 for iOS 6.1.3 on armv7, as an xmake project that builds with [revenant](https://github.com/revenant-ios/revenant)
and its toolchain. The repository holds the React Native host (`src/`, `tools/`, `rules/`), the packages of React Native and
of the native modules it uses (`packages/`, each pinned by url and commit or checksum, our changes in `patches/`), the
examples and the tests, and the docs in `docs/`.

## Build and test

On macOS arm64, with a revenant checkout (`REVENANT_PATH`) that the host builds with:

```
export REVENANT_PATH=/path/to/revenant
xmake f -P . -y
xmake show -P .
xmake test -P .
```

`xmake show -P .` must print `plat: macosx` before the host tests run. `xmake test -P .` runs the host tests; a run that
selects nothing is not a pass.

## Layout

| Path | What it is |
| --- | --- |
| `src/` | the React Native host and its core, Expo and native modules |
| `tools/` | the tools that build the host from its inputs (`inputs.lua`, `module_build.lua`, `host_install.lua`, ...) |
| `rules/` | the xmake rules of React Native |
| `packages/<letter>/<name>/` | the packages: upstream code by url and commit, our changes in `patches/` |
| `examples/` | the host project that builds an application against this repository |
| `tests/` | the tests |
| `docs/` | the guides, references and explanations of React Native |

The requests of the packages follow [AGENTS.md](AGENTS.md): packages of this repository are `react-native@<name>`, the
revenant packages are `revenant@<name>`, and the toolchain packages are `toolchain@<name>`.
