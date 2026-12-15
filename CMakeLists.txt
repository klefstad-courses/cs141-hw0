# The build that `make` runs. You do not need to edit this file.
cmake_minimum_required(VERSION 3.20)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

project(hw0 CXX)

# Your program: ./build/hw
add_executable(hw src/main.cpp)

# Your tests: ./build/hw_gtests (GoogleTest is installed on Openlab).
find_package(GTest)
if (GTest_FOUND)
    add_executable(hw_gtests gtest/gtestmain.cpp gtest/hw_gtests.cpp)
    target_include_directories(hw_gtests PRIVATE ${CMAKE_SOURCE_DIR}/src)
    target_link_libraries(hw_gtests GTest::gtest)
endif()
