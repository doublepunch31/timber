option(TIMBER_WARNINGS_AS_ERRORS "Treat compiler warnings as errors" OFF)

# Applied per target rather than globally so that third-party code fetched into the build
# is not compiled with our warning set.
function(timber_set_warnings target)
    target_compile_options(${target} PRIVATE
        -Wall
        -Wextra
        -Wpedantic
        -Wshadow
        -Wconversion
        -Wsign-conversion
        -Wnon-virtual-dtor
        -Wold-style-cast
    )
    if(TIMBER_WARNINGS_AS_ERRORS)
        target_compile_options(${target} PRIVATE -Werror)
    endif()
endfunction()
