CC      := i686-elf-gcc
# -mgeneral-regs-only: SSE is not enabled at boot, so the compiler must not emit it.
CFLAGS  := -m32 -std=gnu11 -ffreestanding -fno-pie -fno-stack-protector \
           -mgeneral-regs-only -O2 -g -Wall -Wextra -MMD -MP \
           -Isrc/kernel/include
LDFLAGS := -m32 -nostdlib -static -no-pie -Wl,--build-id=none -T linker.ld

BUILD  := build
KERNEL := $(BUILD)/kernel.elf
ISO    := $(BUILD)/thaleban-os.iso

SRCS := $(shell find src -name '*.c' -o -name '*.s')
OBJS := $(SRCS:src/%=$(BUILD)/%.o)

.PHONY: all iso run bear clean
.DELETE_ON_ERROR:

all: $(KERNEL)

$(KERNEL): $(OBJS) linker.ld
	$(CC) $(LDFLAGS) -o $@ $(OBJS)
	grub-file --is-x86-multiboot2 $@

$(BUILD)/%.c.o: src/%.c Makefile
	@mkdir -p $(@D)
	$(CC) $(CFLAGS) -c $< -o $@

$(BUILD)/%.s.o: src/%.s Makefile
	@mkdir -p $(@D)
	$(CC) -m32 -g -c $< -o $@

iso: $(ISO)

$(ISO): $(KERNEL) src/boot/grub.cfg
	@mkdir -p $(BUILD)/iso/boot/grub
	cp $(KERNEL) $(BUILD)/iso/boot/kernel.elf
	cp src/boot/grub.cfg $(BUILD)/iso/boot/grub/grub.cfg
	grub-mkrescue -o $@ $(BUILD)/iso

run: $(ISO)
	qemu-system-i386 -cdrom $(ISO)

# -B: bear only records commands that actually run, so force a full rebuild.
bear:
	bear -- $(MAKE) -B all

clean:
	rm -rf $(BUILD) compile_commands.json

-include $(OBJS:.o=.d)
