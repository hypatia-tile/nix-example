CC := clang

SRC := src/main.c
TARGET := po

.PHONY = all clean

all: $(TARGET)

$(TARGET): $(SRC)
	@$(CC) -o $@ $<

clean:
	@rm -f $(TARGET)
