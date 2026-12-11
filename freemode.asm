default rel

section .data
  
section .rodata
  msg0 db "hello world", 10, 0
section .bss
  
section .text

global main
extern putchar
extern getchar

main:
  push rbp
  mov rbp, rsp
  xor rbx, rbx
  mov rdi, msg0
  call as_write

  xor rax, rax
  mov rsp, rbp
  pop rbp
  ret


as_write:
  push rbp
  mov rbp, rsp
  push 0
  push rdi
  mov rax, [rsp]
  movzx rdi, byte [rax]
  .loop:
  call putchar
  inc qword [rsp+8]
  mov rcx, [rsp+8]
  mov rax, [rsp]
  movzx edi, byte [rax+rcx]
  test rdi, rdi
  jnz .loop
  pop rdi
  pop rax
  mov rsp, rbp
  pop rbp
  ret

call_string: ;; rdi, rsi, rcx -> ([rsi])=>[rdi]
  push rbp
  mov rbp, rsp
  
  mov rsp, rbp
  pop rbp
  ret
section .note.GNU-stack noalloc noexec nowrite progbits