vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO CMA-ES/libcmaes
    REF "v${VERSION}"
    SHA512 c0c9072b00b77e66eb12daa4ba494ebe1a9357b9fb9bcda3ace7daf8ce5d905a8bf68c41e22127313bf1de374d23a4f5aead80597b4af7c028b017a17e50a2d4
    HEAD_REF master
    PATCHES fix-package-metadata.patch
)

string(COMPARE EQUAL "${VCPKG_LIBRARY_LINKAGE}" "dynamic" LIBCMAES_BUILD_SHARED_LIBS)

vcpkg_check_features(OUT_FEATURE_OPTIONS FEATURE_OPTIONS
    FEATURES
        openmp LIBCMAES_USE_OPENMP
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DLIBCMAES_BUILD_SHARED_LIBS=${LIBCMAES_BUILD_SHARED_LIBS}
        -DLIBCMAES_BUILD_EXAMPLES=OFF
        -DLIBCMAES_BUILD_PYTHON=OFF
        -DLIBCMAES_BUILD_TESTS=OFF
        ${FEATURE_OPTIONS}
        -DCMAKE_SKIP_INSTALL_RPATH=ON
        -DCMAKE_DISABLE_FIND_PACKAGE_Doxygen=ON
)

vcpkg_cmake_install()
vcpkg_cmake_config_fixup(CONFIG_PATH lib/cmake/libcmaes)
vcpkg_fixup_pkgconfig()
vcpkg_copy_pdbs()

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include" "${CURRENT_PACKAGES_DIR}/debug/share")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE" "${SOURCE_PATH}/COPYING")
