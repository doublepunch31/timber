set(TIMBER_SANITIZER "" CACHE STRING "Sanitizer to build with: address (ASan and UBSan) or thread (TSan)")
set_property(CACHE TIMBER_SANITIZER PROPERTY STRINGS "" address thread)

if(TIMBER_SANITIZER STREQUAL "address")
    # Without -fno-sanitize-recover, UBSan prints a report and keeps going, so a test that
    # triggers undefined behavior would still pass.
    set(timber_sanitizer_flags -fsanitize=address,undefined -fno-sanitize-recover=undefined)
elseif(TIMBER_SANITIZER STREQUAL "thread")
    set(timber_sanitizer_flags -fsanitize=thread)
elseif(NOT TIMBER_SANITIZER STREQUAL "")
    message(FATAL_ERROR "TIMBER_SANITIZER must be empty, 'address' or 'thread', got '${TIMBER_SANITIZER}'")
endif()

# Applied globally, unlike warnings: every object linked into a sanitized binary, including
# third-party code, has to be instrumented for the reports to be complete and correct.
if(DEFINED timber_sanitizer_flags)
    add_compile_options(${timber_sanitizer_flags} -fno-omit-frame-pointer)
    add_link_options(${timber_sanitizer_flags})
endif()
