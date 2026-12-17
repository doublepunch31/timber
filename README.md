# timber

A Redis-compatible in-memory data store written in C++23.

timber is in early development. The build, test and CI setup is in place; the server does not
accept connections yet.

## Requirements

- CMake 3.25 or newer, and Ninja
- GCC 13 or newer, or Clang 19 or newer. CI builds with GCC 13, Clang 19 and Apple clang.
- Linux or macOS. On Windows, use WSL2.

timber has no runtime dependencies beyond the C++ standard library and POSIX. The unit tests
fetch GoogleTest when the build is configured.

## Build and test

```sh
cmake --preset debug
cmake --build --preset debug
ctest --preset debug
```

Each preset builds into `build/<preset>`:

| Preset | Purpose |
|---|---|
| `debug` | Unoptimized build with debug info |
| `release` | `-O2` with debug info |
| `asan` | AddressSanitizer and UndefinedBehaviorSanitizer |
| `tsan` | ThreadSanitizer |

## Run

```sh
./build/debug/timber --version
```

## Development

- Format with clang-format 23.1.8, the version CI checks against:
  `uvx clang-format==23.1.8 -i <files>`
- Run clang-tidy as part of the build:
  `cmake --preset debug -DTIMBER_CLANG_TIDY=ON && cmake --build --preset debug`
- CI passes `-DTIMBER_WARNINGS_AS_ERRORS=ON`, which turns compiler and clang-tidy warnings into
  errors.

## License

MIT. See [LICENSE](LICENSE).
