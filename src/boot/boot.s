.set MAGIC,    0xE85250D6
.set ARCH,     0                 # 32-bit protected mode i386

.section .multiboot, "a"
.align 8
header_start:
.long MAGIC
.long ARCH
.long header_end - header_start
.long -(MAGIC + ARCH + (header_end - header_start))

.align 8
.short 1, 0                      # information request
.long 16
.long 4, 6                       # basic memory info, memory map

.align 8
.short 6, 0                      # page-align loaded modules
.long 8

.align 8
.short 0, 0                      # end tag
.long 8
header_end:

.section .bss
.align 16
stack_bottom:
.skip 16384
stack_top:

.section .text
.global _start
.type _start, @function
_start:
        mov $stack_top, %esp
        sub $12, %esp            # keep the stack 16-byte aligned at the call
        push %eax                # bootloader magic
        call kernel_main
        cli
1:      hlt
        jmp 1b
.size _start, . - _start

.section .note.GNU-stack, "", @progbits
