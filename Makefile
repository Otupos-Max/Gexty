CXX = g++
AS = nasm
LD = ld

CXXFLAGS = -ffreestanding -fno-exceptions -fno-rtti -nostdlib -Wall -Wextra
ASFLAGS = -f elf32
LDFLAGS = -T linker.ld -m elf_i386

all: gexty.kernel

gexty.kernel: boot/boot.asm src/main.cpp linker.ld
	$(AS) $(ASFLAGS) -o boot/boot.o boot/boot.asm
	$(CXX) $(CXXFLAGS) -m32 -c -o src/main.o src/main.cpp
	$(LD) $(LDFLAGS) -o gexty.kernel boot/boot.o src/main.o

clean:
	rm -f boot/boot.o src/main.o gexty.kernel
