cmake_minimum_required(VERSION 3.16)

project(live_session_task_1_IVI_UI VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.10)

# Content of downloaded design from Figma to Qt or similar
if(EXISTS "${CMAKE_CURRENT_LIST_DIR}/importedcontent/CMakeLists.txt")
    add_subdirectory(${CMAKE_CURRENT_LIST_DIR}/importedcontent)
endif()

qt_add_executable(applive_session_task_1_IVI_UI
    main.cpp
)

set_target_properties(applive_session_task_1_IVI_UI PROPERTIES AUTORCC ON)

target_sources(applive_session_task_1_IVI_UI
    PRIVATE
        iconAssets.qrc
)

qt_add_qml_module(applive_session_task_1_IVI_UI
    URI live_session_task_1_IVI_UI
    QML_FILES
    Main.qml
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(applive_session_task_1_IVI_UI PROPERTIES
    #    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.applive_session_task_1_IVI_UI
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(applive_session_task_1_IVI_UI
    PRIVATE Qt6::Quick
)

install(TARGETS applive_session_task_1_IVI_UI
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
