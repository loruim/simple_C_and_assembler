section .text
global process_array

; void process_array(int *arr, int rows, int cols)
; rdi = arr
; rsi = rows
; rdx = cols

process_array:
    push rbx
    push r12
    push r13
    push r14
    push r15
    
    mov r12, rdi
    mov r13, rsi
    mov rbx, rdx
    
    xor r9, r9  ; индекс строки i
    xor r15d, r15d ; флаг для степени


rows_loop:
    cmp r9, r13
    jge done
    
    xor r10, r10 ; индекс столбца j
    
cols_loop:
    cmp r10, rbx
    jge next_row
    
    ; Вычисляем индекс: i * cols + j
    mov r11, r9
    imul r11, rbx
    add r11, r10
    
    lea r8, [r12 + r11*4] ;r8 = &arr[i][j] ну или arr +0, +4, +8 так как int
    
    mov r14d, [r8]
    mov eax, r14d
    mov ecx, r15d
    add ecx, 1
    call exponentiation
    xor r15d, 1
    
    mov [r8], r14d
    
    inc r10
    jmp cols_loop

funny:
    nop
    
next_row:
    inc r9
    jmp rows_loop 
    
exponentiation:
    imul r14d, eax
    loop exponentiation
    ret 

done:
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret