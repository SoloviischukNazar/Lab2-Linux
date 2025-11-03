cmake_minimum_required(VERSION 3.10)

project(CalculatorProject VERSION 1.0)

add_library(calculator STATIC calculator.cpp)

target_include_directories(calculator PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})

add_executable(my_app main.cpp)

target_link_libraries(my_app PRIVATE calculator)
