section .text
global str_to_num

; Конвертирует ASCII строку в целое (int) число
; Параметры:
; RDI - указатель на ASCII строку
; Возвращает:
; EAX - полученное целое (int) число
str_to_num:
    xor rax, rax
    xor rcx, rcx

.loop:
    movzx ecx, byte [rdi]   ; помещаем в ecx первый символ строки

    cmp cl, 0   ; если конец строки
    je .done

    cmp cl, '0' ; если меньше 0 по ASCII таблице 
    jb .done

    cmp cl, '9' ; если больше 9 по ASCII таблице 
    ja .done

    sub cl, '0' ; преобразовываем в число путём вычитания ASCII значения нуля 

    ; total = total * 10 + current_number
    lea eax, [eax*4 + eax]  ; eax *= 5
    lea eax, [eax*2 + ecx]  ; eax = eax * 2 + ecx
    
    inc rdi
    jmp .loop

.done:
    ret