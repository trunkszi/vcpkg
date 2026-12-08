vcpkg_check_linkage(ONLY_STATIC_LIBRARY)
set(VCPKG_BUILD_TYPE release)
vcpkg_from_git(
    OUT_SOURCE_PATH SOURCE_PATH
    URL https://github.com/trunkszi/cares.git
    REF 071923797713cdcb39cd964749fb6e54490d0726
    HEAD_REF main
)
file(REMOVE "${SOURCE_PATH}/vcpkg.json" "${SOURCE_PATH}/vcpkg-configuration.json")
vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DVCPKG_MANIFEST_MODE=OFF
        -DCMAKE_INSTALL_LIBDIR=lib
        -DCARES_BUILD_TESTS=OFF
        -DCARES_BUILD_TOOLS=OFF
        -DCARES_BUILD_EXAMPLES=OFF
        -DCARES_BUILD_BENCHES=OFF
        -DCARES_INSTALL_PACKAGE=ON
    MAYBE_UNUSED_VARIABLES
        CMAKE_C_FLAGS
        CMAKE_C_FLAGS_RELEASE
        CMAKE_INSTALL_LIBDIR
        VCPKG_MANIFEST_MODE
)
vcpkg_cmake_install()
vcpkg_cmake_config_fixup(PACKAGE_NAME cares CONFIG_PATH lib/cmake/cares)
file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug")
file(GLOB _cares_lib_files "${CURRENT_PACKAGES_DIR}/lib/*")
if(NOT _cares_lib_files)
    file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/lib")
endif()
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
