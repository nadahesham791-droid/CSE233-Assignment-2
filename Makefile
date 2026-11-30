CC = gcc
CFLAGS = -Wall -Wextra

TARGETS = process_creation output_program simple_program
OBJS = file1.o file2.o

.PHONY: all run clean

all: $(TARGETS)

process_creation: process_creation.c
	$(CC) $(CFLAGS) process_creation.c -o process_creation

file1.o: file1.c
	$(CC) $(CFLAGS) -c file1.c -o file1.o

file2.o: file2.c
	$(CC) $(CFLAGS) -c file2.c -o file2.o

output_program: $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) -o output_program

simple_program: simple_program.c
	$(CC) $(CFLAGS) simple_program.c -o simple_program

run: all
	./process_creation
	./output_program
	./simple_program

clean:
	rm -f $(TARGETS) $(OBJS)
