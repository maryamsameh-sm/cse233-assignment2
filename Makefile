all: process_creation output_program simple_program
process_creation: process_creation.c
	gcc -Wall -o process_creation process_creation.c
output_program: file1.c file2.c
	gcc -Wall -o output_program file1.c file2.c
simple_program: simple_program.c
	gcc -Wall -o simple_program simple_program.c
run: all
	@echo "=== fork() example ==="
	./process_creation
	@echo "\n=== Linker example ==="
	./output_program
	@echo "\n=== Loader example ==="
	./simple_program
	@echo "\n=== Libraries loaded ==="
	ldd simple_program
clean:
	rm -f process_creation output_program simple_program

