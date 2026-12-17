include(FetchContent)

if(TIMBER_BUILD_TESTS)
    # A release tarball checked against its hash pins the exact source, while a git tag can be
    # moved. SYSTEM keeps warnings in GoogleTest's headers from failing our -Werror build.
    FetchContent_Declare(googletest
        URL https://github.com/google/googletest/archive/refs/tags/v1.18.0.tar.gz
        URL_HASH SHA256=6e3191c1455468b3fc35a417fb565c1c5071aee1b7e7f85e30cf48a98d37d8b5
        DOWNLOAD_EXTRACT_TIMESTAMP ON
        SYSTEM)
    set(BUILD_GMOCK OFF CACHE BOOL "" FORCE)
    set(INSTALL_GTEST OFF CACHE BOOL "" FORCE)
    FetchContent_MakeAvailable(googletest)
endif()
