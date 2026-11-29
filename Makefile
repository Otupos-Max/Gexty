CXX = clang++
AS = nasm
LD = ld

CXXFLAGS = \
  --target=i686-linux-android \
  -ffreestanding \
  -fno-exceptions \
  -fno-rtti \
  -nostdlib \
  -Wall -Wextra

ASFLAGS = -f elf32
LDFLAGS = -T linker.ld -m elf_i386

ISO_DIR = isodir
ISO_FILE = gexty.iso

all: gexty.kernel

gexty.kernel: boot/boot.asm src/main.cpp linker.ld
	$(AS) $(ASFLAGS) -o boot/boot.o boot/boot.asm
	$(CXX) $(CXXFLAGS) -c -o src/main.o src/main.cpp
	$(LD) $(LDFLAGS) -o gexty.kernel boot/boot.o src/main.o

iso: gexty.kernel
	mkdir -p $(ISO_DIR)/boot/grub
	cp gexty.kernel $(ISO_DIR)/boot/gexty.kernel
	cp boot/grub.cfg $(ISO_DIR)/boot/grub/grub.cfg
	grub-mkrescue -o $(ISO_FILE) $(ISO_DIR)

clean:
	rm -rf $(ISO_DIR) $(ISO_FILE) boot/boot.o src/main.o gexty.kernel
