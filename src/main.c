#include <stdint.h>

#define UART0_BASE 0x101f1000
#define UART_DR    (*(volatile uint32_t *)(UART0_BASE + 0x00))
#define UART_FR    (*(volatile uint32_t *)(UART0_BASE + 0x18))

void uart_putc(char c) {
    while (UART_FR & (1 << 5));  // Wait if TX full
    UART_DR = c;
}

void uart_puts(const char *s) {
    while (*s) uart_putc(*s++);
}

void delay(uint32_t count) {
    for (uint32_t i = 0; i < count; i++) __asm("nop");
}

int main(void) {
    uart_puts("\r\n\r\n=== Bare-Metal Cortex-M Firmware Started ===\r\n");
    uart_puts("UART + GPIO + Timer Demo Running in QEMU\r\n");

    while(1) {
        uart_puts("LED Blink Tick...\r\n");
        delay(2000000);
    }
}
