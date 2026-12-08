unset(W0_GCC_OPTIONS)
if(TARGET_TRIPLET STREQUAL "x64-linux-clang-release")
  set(_w0_toolchain_root "$ENV{TOOLCHAIN_ROOT}")
  if(_w0_toolchain_root STREQUAL "")
    set(_w0_toolchain_root "$ENV{HOME}/.local/toolchain")
  endif()
  file(WRITE "${CURRENT_BUILDTREES_DIR}/${TARGET_TRIPLET}-gcc.cmake" "
  set(CMAKE_C_COMPILER ${_w0_toolchain_root}/gcc-glibc/bin/x86_64-unknown-linux-gnu-gcc)
  set(CMAKE_CXX_COMPILER ${_w0_toolchain_root}/gcc-glibc/bin/x86_64-unknown-linux-gnu-g++)
  ")
  set(VCPKG_CHAINLOAD_TOOLCHAIN_FILE "${CURRENT_BUILDTREES_DIR}/${TARGET_TRIPLET}-gcc.cmake")
  set(W0_GCC_OPTIONS
      -DCMAKE_C_COMPILER=${_w0_toolchain_root}/gcc-glibc/bin/x86_64-unknown-linux-gnu-gcc
      -DCMAKE_CXX_COMPILER=${_w0_toolchain_root}/gcc-glibc/bin/x86_64-unknown-linux-gnu-g++
      -DVCPKG_CHAINLOAD_TOOLCHAIN_FILE=${CURRENT_BUILDTREES_DIR}/${TARGET_TRIPLET}-gcc.cmake
      -DCMAKE_C_FLAGS=-O3
      -DCMAKE_CXX_FLAGS=-O3
      -DCMAKE_C_FLAGS_RELEASE=-O3\ -DNDEBUG
      -DCMAKE_CXX_FLAGS_RELEASE=-O3\ -DNDEBUG
      -DCMAKE_EXE_LINKER_FLAGS=-B/usr/bin\ -fuse-ld=lld
      -DCMAKE_SHARED_LINKER_FLAGS=-B/usr/bin\ -fuse-ld=lld)
endif()
