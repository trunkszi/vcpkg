vcpkg_check_linkage(ONLY_STATIC_LIBRARY)
set(VCPKG_BUILD_TYPE release)

vcpkg_from_git(
    OUT_SOURCE_PATH SOURCE_PATH
    URL https://github.com/trunkszi/grpcxx.git
    REF f70eb8a01edd9ba50f6c1327bf9eac7dd4f199f4
    HEAD_REF main
)
file(REMOVE "${SOURCE_PATH}/vcpkg.json" "${SOURCE_PATH}/vcpkg-configuration.json")

vcpkg_check_features(OUT_FEATURE_OPTIONS FEATURE_OPTIONS
    FEATURES capnproto GRPCXX_ENABLE_CAPNP fory GRPCXX_ENABLE_FORY)
vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        ${FEATURE_OPTIONS}
        -DVCPKG_MANIFEST_MODE=OFF
        -DCMAKE_INSTALL_LIBDIR=lib
        -DGRPCXX_BUILD_TESTING=OFF
        -DGRPCXX_BUILD_BENCHMARKS=OFF
        -DGRPCXX_BUILD_EXAMPLES=OFF
        -DGRPCXX_ENABLE_PROTOBUF=ON
    MAYBE_UNUSED_VARIABLES CMAKE_INSTALL_LIBDIR VCPKG_MANIFEST_MODE
)
vcpkg_cmake_install()
vcpkg_cmake_config_fixup(PACKAGE_NAME grpcxx CONFIG_PATH lib/cmake/grpcxx)
file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug")
vcpkg_copy_tools(TOOL_NAMES protoc-gen-grpcxx AUTO_CLEAN)
if("capnproto" IN_LIST FEATURES)
    vcpkg_copy_tools(TOOL_NAMES grpcxx-codegen AUTO_CLEAN)
endif()
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
