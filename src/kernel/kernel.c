#include <stdint.h>

#define MULTIBOOT2_MAGIC 0x36D76289

void kernel_main(uint32_t magic)
{
        if (magic != MULTIBOOT2_MAGIC) {
                return;
        }
}
