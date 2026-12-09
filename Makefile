NASM    := nasm
LD      := ld
NASMFLAGS := -f elf64
TARGET  := hello

.PHONY: all run clean

all: $(TARGET)

$(TARGET): $(TARGET).o
	$(LD) $< -o $@

%.o: %.asm
	$(NASM) $(NASMFLAGS) $< -o $@

run: $(TARGET)
	./$(TARGET)

clean:
	rm -f $(TARGET) $(TARGET).o
