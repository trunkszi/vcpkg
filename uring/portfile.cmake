vcpkg_check_linkage(ONLY_STATIC_LIBRARY)
set(VCPKG_BUILD_TYPE release)
set(VCPKG_POLICY_EMPTY_PACKAGE enabled)

vcpkg_from_git(
    OUT_SOURCE_PATH SOURCE_PATH
    URL https://github.com/trunkszi/uring.git
    REF d7cadd5ad9bfea0e3fce56a953b4c04e98040f7c
    HEAD_REF main
)

file(REMOVE "${SOURCE_PATH}/vcpkg.json" "${SOURCE_PATH}/vcpkg-configuration.json")

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DVCPKG_MANIFEST_MODE=OFF
        -DCMAKE_INSTALL_LIBDIR=lib
        -DURING_AUTO_DOWNLOAD_TOOLCHAIN=OFF
        -DURING_BUILD_TESTS=OFF
        -DURING_BUILD_TOOLS=OFF
        -DURING_BUILD_EXAMPLES=OFF
        -DURING_BUILD_BENCHES=OFF
        -DURING_ENABLE_SANITIZERS=OFF
        -DURING_INSTALL_PACKAGE=ON
    MAYBE_UNUSED_VARIABLES
        CMAKE_C_FLAGS
        CMAKE_C_FLAGS_RELEASE
        CMAKE_INSTALL_LIBDIR
        VCPKG_MANIFEST_MODE
)

vcpkg_cmake_install()

vcpkg_cmake_config_fixup(PACKAGE_NAME uring CONFIG_PATH lib/cmake/uring)
file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug")
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
