cmake_minimum_required(VERSION 3.10)
project(App)


set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_SOURCE_DIR}/out/lib)
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${CMAKE_SOURCE_DIR}/out/lib)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_SOURCE_DIR})


add_subdirectory(modules/caesar_cipher)
add_subdirectory(modules/xor_cipher)

# Include headers
include_directories(
    ${CMAKE_SOURCE_DIR}/modules/caesar_cipher/inc
    ${CMAKE_SOURCE_DIR}/modules/xor_cipher/inc
)

add_executable(app application/app.c)

# Link libraries
target_link_libraries(app
    caesar_cipher
    xor_cipher
)

set_target_properties(app PROPERTIES
    INSTALL_RPATH "$ORIGIN/../out/lib"
    BUILD_RPATH "$ORIGIN/../out/lib"
)
