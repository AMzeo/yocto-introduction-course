.DEFAULT_GOAL := all

CFLAGS = -Wall -Wextra -O2
PICFLAGS = -fPIC

CROSS_COMPILE ?= aarch64-linux-gnu-
CC = $(CROSS_COMPILE)gcc

message.o: message.c message.h
	$(CC) $(CFLAGS) $(PICFLAGS) -c message.c -o message.o

libmessage.so: message.o
	$(CC) -shared -o libmessage.so message.o

main.o: main.c message.h
	$(CC) $(CFLAGS) -c main.c -o main.o

hello: main.o libmessage.so
	$(CC) -o hello main.o -L. -lmessage -Wl,-rpath,'$$ORIGIN'

all: hello

clean:
	rm -f hello main.o message.o libmessage.so

.PHONY: all clean