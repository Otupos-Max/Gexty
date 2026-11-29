extern "C" void gexty_main() {
    volatile unsigned short* vga =
        (volatile unsigned short*)0xB8000;

    const char* texto = "Gexty";

    for (unsigned int i = 0; texto[i] != '\0'; i++) {
        vga[i] = (unsigned short)(texto[i] | (0x0F << 8));
    }

    while (true) {
        // O sistema fica em espera
    }
}
