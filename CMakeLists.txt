cmake_minimum_required(VERSION 3.20)
project(cppgame CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Dependencies via vcpkg (manifest mode)
find_package(OpenGL REQUIRED)
find_package(glfw3 CONFIG REQUIRED)
find_package(glm CONFIG REQUIRED)

add_executable(cppgame
    src/main.cpp
)

target_include_directories(cppgame PRIVATE src)

target_link_libraries(cppgame PRIVATE
    OpenGL::GL
    glfw
    glm::glm
)

# Warnings
if (MSVC)
  target_compile_options(cppgame PRIVATE /W4 /permissive-)
else()
  target_compile_options(cppgame PRIVATE -Wall -Wextra -Wpedantic)
endif()
