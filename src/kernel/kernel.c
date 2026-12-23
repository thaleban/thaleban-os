#include <drivers/vga.h>
#include <stdint.h>

#define MULTIBOOT2_MAGIC 0x36D76289

void kernel_main(uint32_t magic)
{
        if (magic != MULTIBOOT2_MAGIC) {
                return;
        }

        vga_clear();
        vga_write("KERNEL LOADED!");
}
