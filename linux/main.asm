section .data
    msg db "Hello write please number",10
    len equ $ - msg

section .bss
    BUFFER_SIZE equ 255
    buffer resb BUFFER_SIZE

    RES_BUFFER_SIZE equ 255
    res_buffer resb RES_BUFFER_SIZE

section .text
global _start

extern str_to_num
extern num_to_str

_start:
    mov rax, 1
    mov rdi, 1
    mov rsi, msg
    mov rdx, len
    syscall

    mov rax, 0
    mov rdi, 0
    mov rsi, buffer
    mov rdx, BUFFER_SIZE
    syscall

    lea rdi, buffer

    call str_to_num

    lea rdi, [res_buffer + RES_BUFFER_SIZE]

    call num_to_str

    mov rsi, rax
    mov rax, 1
    mov rdi, 1
    mov rdx, RES_BUFFER_SIZE
    syscall

    mov rax, 60
    mov rdi, 0
    syscall

