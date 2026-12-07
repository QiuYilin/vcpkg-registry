vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO QiuYilin/taskgraph
    REF "v${VERSION}"
    SHA512 8781fdffbf58a3e9b8496c4373716560aad5350af5e0b4638b90fe947fbf2efdb1c839b69ffd0059f6d4b8f11fdfe00ae5672f985c337055db322e7db1c03534
    HEAD_REF main
)

if("ui-imgui" IN_LIST FEATURES AND "ui-qt" IN_LIST FEATURES)
    message(FATAL_ERROR "taskgraph: features 'ui-imgui' and 'ui-qt' are mutually exclusive; enable only one.")
endif()

if("ui-qt" IN_LIST FEATURES)
    set(_taskgraph_ui qt)
elseif("ui-imgui" IN_LIST FEATURES)
    set(_taskgraph_ui imgui)
else()
    set(_taskgraph_ui none)
endif()

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DBUILD_TESTING=OFF
        -DBUILD_EXAMPLES=OFF
        -DTASKGRAPH_UI=${_taskgraph_ui}
)

vcpkg_cmake_install()
vcpkg_copy_pdbs()
vcpkg_cmake_config_fixup(CONFIG_PATH share/taskgraph)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
