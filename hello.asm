section .rodata
msg db "hello", 10, 0
msg_num db "count: %d", 10, 0

section .rodata

section .data
v1 dq 32
v2 dq 64
v3 dq 32
va dq 32, 32, 32, 32

section .bss

section .text

global main
extern printf

main:
    push rbp
    mov rbp, rsp

    lea rdi, [msg]
    
    xor eax, eax
    call printf
    lea rdi, [msg]
    xor eax, eax
    call printf
    xor eax, eax
    lea rdi, [msg_num]
    mov rsi, rax
    call printf
    xor eax, eax
    pop rbp
    ret


section .note.GNU-stack noalloc noexec nowrite progbits