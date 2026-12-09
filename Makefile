NASM    := nasm
LD      := ld
NASMFLAGS := -f elf64
LDFLAGS := -z noseparate-code
TARGET  := hello

.PHONY: all run clean

all: $(TARGET)

$(TARGET): $(TARGET).o
	$(LD) $(LDFLAGS) $< -o $@

%.o: %.asm
	$(NASM) $(NASMFLAGS) $< -o $@

run: $(TARGET)
	./$(TARGET)

clean:
	rm -f $(TARGET) $(TARGET).o
