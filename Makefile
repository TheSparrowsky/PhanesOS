NASM := nasm
QEMU := qemu-system-x86_64

BUILD := build
BOOT := $(BUILD)/boot.bin
STAGE2 := $(BUILD)/stage2.bin
IMAGE := $(BUILD)/phanesos.img

.PHONY: all run clean

all: $(IMAGE)
	
$(BOOT): boot/boot.asm
	mkdir -p $(BUILD)
	$(NASM) -f bin $< -o $@

$(STAGE2): boot/stage2.asm
	mkdir -p $(BUILD)
	$(NASM) -f bin boot/stage2.asm -o $(STAGE2)

$(IMAGE): $(BOOT) $(STAGE2)
	cat $(BOOT) $(STAGE2) > $(IMAGE)

run: all
	$(QEMU) \
		-accel tcg \
		-m 128M \
		-smp 1 \
		-drive file=$(IMAGE),format=raw \
		-boot c \
		-snapshot \
		-nic none \
		-no-reboot

clean:
	rm -rf $(BUILD)
