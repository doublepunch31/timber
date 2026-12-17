cmake_minimum_required(VERSION 3.25)

project(timber VERSION 0.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

option(TIMBER_BUILD_TESTS "Build the unit tests" ON)

list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/cmake")
include(warnings)
include(sanitizers)
include(clang_tidy)
include(dependencies)

add_executable(timber src/main.cpp)
target_compile_definitions(timber PRIVATE TIMBER_VERSION="${PROJECT_VERSION}")
timber_set_warnings(timber)
timber_apply_clang_tidy(timber)

if(TIMBER_BUILD_TESTS)
    enable_testing()
    add_subdirectory(tests/unit)
endif()
