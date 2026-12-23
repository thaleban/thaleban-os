ENTRY(_start)

SECTIONS
{
        . = 1M;

        /* GRUB only searches the first 8 KiB of the file for the header. */
        .multiboot : { KEEP(*(.multiboot)) }

        .text   : ALIGN(4K) { *(.text .text.*) }
        .rodata : ALIGN(4K) { *(.rodata .rodata.*) }
        .data   : ALIGN(4K) { *(.data .data.*) }
        .bss    : ALIGN(4K) { *(COMMON) *(.bss .bss.*) }

        /DISCARD/ : { *(.comment) *(.eh_frame) *(.note.*) }
}
