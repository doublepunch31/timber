option(TIMBER_CLANG_TIDY "Run clang-tidy on timber's own targets during the build" OFF)

if(TIMBER_CLANG_TIDY)
    # Homebrew installs LLVM outside the default PATH so it does not shadow Apple clang.
    find_program(TIMBER_CLANG_TIDY_EXE
        NAMES clang-tidy-19 clang-tidy
        PATHS /opt/homebrew/opt/llvm/bin /usr/local/opt/llvm/bin
        REQUIRED)
    set(timber_clang_tidy_command "${TIMBER_CLANG_TIDY_EXE}")
    if(TIMBER_WARNINGS_AS_ERRORS)
        list(APPEND timber_clang_tidy_command "--warnings-as-errors=*")
    endif()
endif()

# Per target for the same reason as the warning flags: fetched third-party code is not ours to
# lint.
function(timber_apply_clang_tidy target)
    if(TIMBER_CLANG_TIDY)
        set_target_properties(${target} PROPERTIES CXX_CLANG_TIDY "${timber_clang_tidy_command}")
    endif()
endfunction()
