section .multiboot
align 4

MAGIC equ 0x1BADB002
FLAGS equ 0
CHECKSUM equ -(MAGIC + FLAGS)

dd MAGIC
dd FLAGS
dd CHECKSUM

section .text
global _start
extern gexty_main

_start:
    call gexty_main

.halt:
    cli
    hlt
    jmp .halt
