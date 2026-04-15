CC = gcc
CFLAGS = -Wall -Wextra -pthread

TARGET = server
SRC = server.c

all:
        $(CC) $(CFLAGS) $(SRC) -o $(TARGET)

clean:
        rm -f $(TARGET)
