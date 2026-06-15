CC = arm-none-eabi-gcc
AS = arm-none-eabi-as
LD = arm-none-eabi-ld
OBJCOPY = arm-none-eabi-objcopy

CFLAGS = -mcpu=cortex-m3 -mthumb -g -Wall -O0 -nostdlib
LDFLAGS = -T linker.ld

all: firmware.bin

startup.o: src/startup.s
	$(AS) -mcpu=cortex-m3 -g $< -o $@

main.o: src/main.c
	$(CC) $(CFLAGS) -c $< -o $@

firmware.elf: startup.o main.o
	$(LD) $(LDFLAGS) $^ -o $@

firmware.bin: firmware.elf
	$(OBJCOPY) -O binary $< $@

run: firmware.bin
	qemu-system-arm -M versatilepb -m 128M -nographic -kernel firmware.bin

clean:
	rm -f *.o *.elf *.bin
