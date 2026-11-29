CXX = g++
CXXFLAGS = -ffreestanding -fno-exceptions -fno-rtti -nostdlib -Wall -Wextra

all: gexty.kernel

gexty.kernel: src/main.cpp
	$(CXX) $(CXXFLAGS) -o gexty.kernel src/main.cpp

clean:
	rm -f gexty.kernel
