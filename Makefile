NASM := nasm
QEMU := qemu-system-x86_64

BUILD := build
BOOT := $(BUILD)/boot.bin

.PHONY: all run clean

all: $(BOOT)
	
$(BOOT): boot/boot.asm
	mkdir -p $(BUILD)
	$(NASM) -f bin $< -o $@

run: all
	$(QEMU) \
		-accel tcg \
		-m 128M \
		-smp 1 \
		-drive file=$(BOOT),format=raw \
		-boot c \
		-snapshot \
		-nic none \
		-no-reboot

clean:
	rm -f $(BOOT)
