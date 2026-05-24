cmake_minimum_required(VERSION 3.20)

project(hal
    VERSION 1.0.0
    DESCRIPTION "HAL library for STM32F7"
    LANGUAGES C
)

set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_SOURCE_DIR}/lib)
set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)

file(GLOB_RECURSE SOURCES "Src/*.c")
add_library(${PROJECT_NAME} STATIC ${SOURCES})

target_compile_definitions(${PROJECT_NAME} PUBLIC 
    USE_HAL_DRIVER
    STM32F746xx
)

target_include_directories(${PROJECT_NAME} PUBLIC 
    ${CMAKE_CURRENT_SOURCE_DIR}/Inc
    ${CMAKE_CURRENT_SOURCE_DIR}/Inc/Legacy
    ${CMAKE_CURRENT_SOURCE_DIR}/cmsis/inc
    ${CMAKE_CURRENT_SOURCE_DIR}/cmsis/dev/inc
    ${CMAKE_CURRENT_SOURCE_DIR}/custom
)
