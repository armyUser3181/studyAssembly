default rel

section .rodata
    msg_hello db "hello world", 10, 0
    msg_input db "enter: ", 0
    fmt_line db 37, 91, 94, 10, 93, 0
    msg_s db "string: [%s]", 10, 0
    msg_num db "count: %d", 10, 0
    fmt_char db "%c", 0
    fmt_int db "%d", 0
    cha_space db " ", 0
    cha_line db 10, 0
    fmt_cil db "<[%3d] [%c]> ", 0
    fmt_clear db 27, 91, 50, 74, 27, 91, 49, 59, 49, 72, 0
section .rodata

section .data
    v1 dq 32
    v2 dq 64
    v3 dq 32
    va dq 32, 32, 32, 32
    vp dq 0

section .bss
    buffer resb 1024
    local resb 1024

section .text

global main
extern printf
extern scanf

main:
    push rbp
    mov rbp, rsp

    lea rdi, [msg_hello]
    xor eax, eax
    call printf
    lea rdi, [msg_input]
    xor eax, eax
    call printf
    xor eax, eax
    lea rdi, [fmt_line]
    lea rsi, [buffer]
    xor al, al
    inc al
    call scanf

    call clear_print

    xor eax, eax
    lea rdi, [msg_s]
    lea rsi, [buffer]
    xor al, al
    inc al
    call printf

    xor eax, eax
    lea rdi, [buffer]
    xor al, al
    call byte_print

    lea rdi, [msg_num]
    mov rsi, rax
    xor al, al
    inc al
    xor eax, eax
    lea rbx, [printf]
    mov [vp], rbx
    call caller
    xor eax, eax

    mov rdi, buffer
    mov rsi, msg_hello
    mov rcx, 13
    call smemcpy

    mov rdi, buffer
    xor rax, rax
    call printf

    mov rsp, rbp
    pop rbp
    ret

caller:
    push rbp
    mov rbp, rsp
    and rsp, -16
    call [vp]
    mov rsp, rbp
    pop rbp
    ret

byte_print: ; print rdi
    push rbp
    mov rbp, rsp
    xor rax, rax
    push rdi; string // 8
    push rax; index // 0
    
    char_loop:
    mov rax, [rsp+8]
    mov rbx, [rsp]
    mov rbx, [rax + rbx]
    lea rdi, [fmt_cil]
    and rbx, 255
    cmp rbx, 10
    jz char_loop_end
    mov rsi, rbx
    mov rdx, rbx
    mov al, 2
    xor al, al
    call printf
    xor al, al
    inc qword [rsp]
    mov rax, [rsp]
    and rax, 7
    cmp rax, 0
    jnz not_line
    lea rdi, [cha_line]
    xor al, al
    call printf
    xor al, al
    not_line:

    cmp rbx, 0
    jnz char_loop
    char_loop_end:
    lea rdi, [cha_line]
    xor al, al
    call printf
    xor al, al

    mov rsp, rbp
    pop rbp
    ret

clear_print:
    push rbp
    mov rbp, rsp
    lea rdi, [fmt_clear]
    xor rax, rax
    call printf
    xor rax, rax
    mov rsp, rbp
    pop rbp
    ret

smemcpy: ; rdi << rsi, len : rcx
    push rbp
    mov rbp, rsp
    push rdi
    push rsi
    smemcpy_table:
    cmp rcx, 1
    jc smemcpy_jump_zero
    cmp rcx, 2
    jc smemcpy_jump_byte
    cmp rcx, 4
    jc smemcpy_jump_word
    cmp rcx, 8
    jc smemcpy_jump_dword
    smemcpy_jump_qword:
    mov rdx, [rsi]
    mov [rdi], rdx
    add rsi, 8
    add rdi, 8
    sub rcx, 8
    cmp rcx, 8
    jnc smemcpy_jump_qword
    jmp smemcpy_table
    smemcpy_jump_dword:
    mov edx, [rsi]
    mov [rdi], edx
    add rsi, 4
    add rdi, 4
    sub rcx, 4
    jmp smemcpy_table
    smemcpy_jump_word:
    mov dx, [rsi]
    mov [rdi], dx
    add rsi, 2
    add rdi, 2
    sub rcx, 2
    jmp smemcpy_table
    smemcpy_jump_byte:
    mov dl, [rsi]
    mov [rdi], dl
    inc rsi
    inc rdi
    dec rcx
    jmp smemcpy_table
    smemcpy_jump_zero:
    pop rsi
    pop rdi
    mov rsp, rbp
    pop rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits