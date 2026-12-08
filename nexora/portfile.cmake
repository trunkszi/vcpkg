vcpkg_check_linkage(ONLY_STATIC_LIBRARY)
set(VCPKG_BUILD_TYPE release)
set(VCPKG_POLICY_EMPTY_PACKAGE enabled)

vcpkg_from_git(
    OUT_SOURCE_PATH SOURCE_PATH
    URL https://github.com/trunkszi/nexora.git
    REF 7ccab356e979e8b7131827bc34bb9c5e15de8b1b
    HEAD_REF main
)
file(REMOVE "${SOURCE_PATH}/vcpkg.json" "${SOURCE_PATH}/vcpkg-configuration.json")

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DVCPKG_MANIFEST_MODE=OFF
        -DCMAKE_INSTALL_LIBDIR=lib
        -DNEXORA_BUILD_TESTS=OFF
        -DNEXORA_BUILD_EXAMPLES=OFF
        -DNEXORA_BUILD_BENCHES=OFF
        -DNEXORA_BUILD_TOOLS=OFF
        -DNEXORA_ENABLE_SANITIZERS=OFF
        -DNEXORA_INSTALL_PACKAGE=ON
    MAYBE_UNUSED_VARIABLES CMAKE_INSTALL_LIBDIR VCPKG_MANIFEST_MODE
)
vcpkg_cmake_install()
vcpkg_cmake_config_fixup(PACKAGE_NAME nexora CONFIG_PATH lib/cmake/nexora)
file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug")
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
