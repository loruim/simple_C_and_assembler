main: main.o process.o
	gcc main.o process.o -o main
main.o: main.c
	gcc -c main.c -o main.o
process.o: process.asm
	nasm -f elf64 process.asm -o process.o
clean:
	rm *.o