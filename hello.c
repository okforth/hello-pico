#include <stdio.h>
#include "pico/stdlib.h"

int main() {
    // Initialize stdio (USB/UART)
    stdio_init_all();
    
    // Wait a moment for USB to enumerate
    sleep_ms(2000);
    
    printf("Hello, Pico 2 W (RP2350)!\n");
    
    int count = 0;
    while (true) {
        printf("Count: %d\n", count++);
        sleep_ms(1000);  // Wait 1 second
    }
    
    return 0;
}
