vcpkg_check_linkage(ONLY_STATIC_LIBRARY)
set(VCPKG_BUILD_TYPE release)

vcpkg_from_git(
    OUT_SOURCE_PATH SOURCE_PATH
    URL https://github.com/trunkszi/greptimedb.git
    REF 237f6aee2f2a42a14453ff2b75abaa662989a2a8
    HEAD_REF main
)
set(GREPTIME_PROTO_REVISION acb247415b8f4c2f0750783dab4e1f38c71f5860)
vcpkg_from_git(
    OUT_SOURCE_PATH PROTO_PATH
    URL https://github.com/GreptimeTeam/greptime-proto.git
    REF "${GREPTIME_PROTO_REVISION}"
    HEAD_REF main
)
file(REMOVE "${SOURCE_PATH}/vcpkg.json" "${SOURCE_PATH}/vcpkg-configuration.json")

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        "-DGREPTIME_PROTO_DIR=${PROTO_PATH}"
        "-DGREPTIME_PROTO_VERIFIED_REVISION=${GREPTIME_PROTO_REVISION}"
        "-DVCPKG_HOST_TRIPLET=${HOST_TRIPLET}"
        -DVCPKG_MANIFEST_MODE=OFF
        -DCMAKE_INSTALL_LIBDIR=lib
        -DGREPTIMEDB_BUILD_TESTING=OFF
        -DGREPTIMEDB_BUILD_BENCHMARKS=OFF
        -DGREPTIMEDB_BUILD_EXAMPLES=OFF
    MAYBE_UNUSED_VARIABLES CMAKE_INSTALL_LIBDIR VCPKG_MANIFEST_MODE
)
vcpkg_cmake_install()
vcpkg_cmake_config_fixup(PACKAGE_NAME greptimedb CONFIG_PATH lib/cmake/greptimedb)
file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug")
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE" "${PROTO_PATH}/LICENSE")
