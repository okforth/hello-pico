cmake_minimum_required(VERSION 3.12)

# Set the pico board to pico2_w BEFORE including the SDK
set(PICO_BOARD pico2_w)

# Include the pico sdk import script
include(pico_sdk_import.cmake)

# Set project name and supported languages
project(hello C CXX ASM)

# Initialise the pico sdk
pico_sdk_init()

# Create executable
add_executable(hello
    hello.c
)

# Link the necessary libraries
target_link_libraries(hello
    pico_stdlib
)

# Enable UART output, disable USB output
pico_enable_stdio_usb(hello 0)
pico_enable_stdio_uart(hello 1)

# Create map/bin/hex/uf2 file etc.
pico_add_extra_outputs(hello)
