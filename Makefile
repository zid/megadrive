PREFIX ?= m68k-unknown-none-elf-
CC = $(PREFIX)gcc
AS = $(PREFIX)as
OC = $(PREFIX)objcopy
CFLAGS = -ffreestanding -nostartfiles -nostdlib -nodefaultlibs -O2 -W -Wall -march=68000

all: rom.bin

rom.bin: header.o entry.o main.o dma.o
	$(CC) header.o entry.o main.o dma.o -o rom.elf -Tlinker.ld $(CFLAGS)
	$(OC) --dump-section .rom=rom.bin rom.elf
	$(OC) --dump-section .data=data.bin rom.elf
	cat rom.bin data.bin > game.smd

%.o: %.c
	$(CC) $^ -c -o $@ $(CFLAGS)

%.o: %.S
	$(AS) $^ -o $@

clean:
	rm -f header.o
	rm -f rom.bin
	rm -f rom.elf
