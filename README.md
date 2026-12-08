# trunkszi vcpkg overlay

This overlay provides pinned vcpkg ports for the trunkszi C++ libraries,
patched upstream dependencies, and the optional Apache Fory C++ runtime.
Each port records its upstream project's license.

| Category | Ports |
| --- | --- |
| trunkszi libraries | `uarch`, `uring`, `cares`, `zerolog`, `nexora`, `grpcxx`, `greptimedb`, `clapp` |
| Patched dependencies | `glaze`, `c-ares`, `aws-lc`, `abseil`, `protobuf`, `zlib`, `gtest`, `benchmark` |
| Optional runtime | `fory` |

## Local use

Clone the overlay and pass it to vcpkg. The trunkszi libraries require a
C++26 compiler with reflection support. Use your project's triplet and
pass its triplet directory with `--overlay-triplets` when needed.

```sh
git clone https://github.com/trunkszi/vcpkg.git "$HOME/.local/trunkszi-vcpkg"
vcpkg install uarch --overlay-ports="$HOME/.local/trunkszi-vcpkg"
```

## CI use

Set `TRUNKSZI_VCPKG_SHA` to the full commit SHA for the overlay and use a
separate checkout in the job workspace.

```sh
git init trunkszi-vcpkg
git -C trunkszi-vcpkg fetch --depth=1 https://github.com/trunkszi/vcpkg.git "$TRUNKSZI_VCPKG_SHA"
git -C trunkszi-vcpkg checkout --detach FETCH_HEAD
vcpkg install --overlay-ports="$PWD/trunkszi-vcpkg"
```

The CI example assumes the working directory contains the project's
`vcpkg.json`. Use the project's vcpkg baseline and triplet configuration.
