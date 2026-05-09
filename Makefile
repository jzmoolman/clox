CC=clang
CFLAGS=-Wall -Wextra -Wpedantic -std=c11 -g

TARGET=main
SRC=main.c chunk.c memory.c debug.c value.c
OBJ=$(SRC:.c=.o)

$(TARGET): $(OBJ)
	$(CC) $(CFLAGS) -o $(TARGET) $(OBJ)

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

run: $(TARGET)
	./$(TARGET)

clean:
	rm -f $(TARGET) $(OBJ)
