compilation:
nasm -f elf64 main.asm -o main.o
nasm -f elf64 str_to_num.asm -o str_to_num.o
nasm -f elf64 num_to_str.asm -o num_to_str.o

linking:
ld main.o str_to_num.o num_to_str.o -o main
