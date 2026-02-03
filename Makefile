PREFIX ?= m68k-unknown-none-elf-
CC = $(PREFIX)gcc
AS = $(PREFIX)as
OC = $(PREFIX)objcopy
CFLAGS = -ffreestanding -nostartfiles -nostdlib -nodefaultlibs -O2 -W -Wall -march=68000

all: rom.bin

rom.bin: header.o main.o dma.o
	$(CC) header.o main.o dma.o -o rom.elf -Tlinker.ld $(CFLAGS)
	$(OC) --dump-section .rom=rom.bin rom.elf

%.o: %.c
	$(CC) $^ -c -o $@ $(CFLAGS)

header.o: header.S
	$(AS) header.S -o header.o

clean:
	rm -f header.o
	rm -f rom.bin
	rm -f rom.elf
