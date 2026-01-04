section .text
global num_to_str

; Конвертирует целое (int) число в ASCII строку
; Параметры:
; RAX - число для конвертации
; RDI - указатель на последний байт буфера
; Возвращает:
; RAX - указатель на начало получившейся строки в буфере
num_to_str:
    mov rsi, 10

    dec rdi
    mov byte [rdi], 0   ; нуль терминатор
    
    dec rdi
    mov byte [rdi], 10  ; перенос строки
    
.loop:
    xor rdx, rdx
    div rsi         ; RAX /= RSI; остаток в RDX

    add dl, '0'

    dec rdi
    mov [rdi], dl

    test rax, rax   ; если rax != 0 - продолжаем
    jnz .loop

    mov rax, rdi

    ret