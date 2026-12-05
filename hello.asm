default rel

section .rodata
    msg_hello db "hello", 10, 0
    msg_input db "enter: ", 10, 0
    msg_output db "%s", 10, 0
    msg_num db "count: %d", 10, 0

section .rodata

section .data
    v1 dq 32
    v2 dq 64
    v3 dq 32
    va dq 32, 32, 32, 32
    vp dq 0

section .bss
    buffer resb 1024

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
    lea rdi, [msg_output]
    lea rsi, [buffer]
    xor al, al
    inc al
    call scanf

    xor eax, eax
    lea rdi, [msg_output]
    lea rsi, [buffer]
    xor al, al
    inc al
    call printf

    lea rdi, [msg_num]
    mov rsi, rax
    xor al, al
    inc al
    xor eax, eax
    lea rbx, [printf]
    mov [vp], rbx
    call caller
    xor eax, eax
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

section .note.GNU-stack noalloc noexec nowrite progbits