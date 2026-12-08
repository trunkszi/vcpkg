if(EXISTS "${CURRENT_INSTALLED_DIR}/include/openssl/ssl.h")
    message(FATAL_ERROR "Can't build aws-lc if openssl/boringssl/libressl is installed. Please remove openssl/boringssl/libressl, and try install aws-lc again if you need it.")
endif()

vcpkg_check_linkage(ONLY_STATIC_LIBRARY)
vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO aws/aws-lc
    REF cd481c207e38f06aeb5766f4a1cdfce10a4c0af8
    PATCHES c-runtime-only.patch
    SHA512 d5dae38d6dd76eeacd5d1a5c6f1f5686f8e7f58e01ef5e3911ef4beefd6158c329a519ec4b7cad257009f3aa0202137b00d7d435cf5c68551f1b91e60bf94d6c
)
# Filter before the documented environment override so operators retain its semantics.
vcpkg_replace_string("${SOURCE_PATH}/crypto/fipsmodule/cpucap/cpu_intel.c"
    "  OPENSSL_cpucap_initialized = 1;"
    [=[  // Avoid wide-vector downclocking on the deployment policy's legacy Intel set.
  const uint32_t intel_family = (eax >> 8) & 15u;
  const uint32_t intel_model = ((eax >> 4) & 15u) | ((eax >> 12) & 240u);
  if (is_intel && intel_family == 6u &&
      (intel_model == 0x55u || intel_model == 0x6au || intel_model == 0x6cu ||
       intel_model == 0x7du || intel_model == 0x7eu || intel_model == 0x8cu ||
       intel_model == 0x8du || intel_model == 0xa7u)) {
    OPENSSL_ia32cap_P[2] &=
        ~((1u << 16) | (1u << 17) | (1u << 28) | (1u << 30) | (1u << 31));
  }

  OPENSSL_cpucap_initialized = 1;]=])

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DBUILD_TESTING=OFF
        -DBUILD_TOOL=OFF
        -DDISABLE_PERL=ON
        -DDISABLE_GO=ON
        -DBUILD_LIBSSL=ON
)
vcpkg_cmake_install()
if(VCPKG_BUILD_TYPE STREQUAL "debug")
    file(COPY "${CURRENT_PACKAGES_DIR}/debug/include/" DESTINATION "${CURRENT_PACKAGES_DIR}/include")
endif()
vcpkg_fixup_pkgconfig()
file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include" "${CURRENT_PACKAGES_DIR}/debug/share")
set(OPENSSL_VERSION_MAJOR 1)
set(OPENSSL_VERSION_MINOR 1)
set(OPENSSL_VERSION_FIX 1)
configure_file("${CMAKE_CURRENT_LIST_DIR}/vcpkg-cmake-wrapper.cmake.in"
    "${CURRENT_PACKAGES_DIR}/share/openssl/vcpkg-cmake-wrapper.cmake" @ONLY)
vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")

file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
