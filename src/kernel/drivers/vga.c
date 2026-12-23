#include <drivers/vga.h>
#include <stdint.h>

#define VGA_ADDRESS ((volatile uint16_t *)0xB8000)
#define VGA_WIDTH 80
#define VGA_HEIGHT 25

static uint8_t cursor_x = 0;
static uint8_t cursor_y = 0;

static uint16_t color = VGA_BLACK << 4 | VGA_WHITE;

void vga_color(uint16_t new_color)
{
        color = new_color;
}

uint16_t vga_setcolor(uint8_t fg, uint8_t bg)
{
        return bg << 4 | fg;
}

void vga_clear(void)
{
        for (int i = 0; i < VGA_WIDTH * VGA_HEIGHT; i++) {
                VGA_ADDRESS[i] = color << 8 | ' ';
        }
        cursor_x = 0;
        cursor_y = 0;
}

void vga_putc(char c, uint8_t x, uint8_t y)
{
        VGA_ADDRESS[y * VGA_WIDTH + x] = color << 8 | (uint8_t)c;
}

void vga_write(char *s)
{
        while (*s) {
                vga_putc(*s++, cursor_x++, cursor_y);
        }
}
