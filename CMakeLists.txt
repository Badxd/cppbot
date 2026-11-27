cmake_minimum_required(VERSION 3.20)

project(CppBot VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

find_package(CppGram 1.0.0 EXACT CONFIG REQUIRED)

add_executable(cppbot src/main.cpp)

target_link_libraries(cppbot PRIVATE
    cppgram::cppgram
)

target_compile_options(cppbot PRIVATE
    -Wall
    -Wextra
    -Wpedantic
)

install(TARGETS cppbot RUNTIME DESTINATION bin)
