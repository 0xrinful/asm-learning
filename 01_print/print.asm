BITS 64

GLOBAL _start

section .data
    msg db "Hello, world!", 10   ; the string to print (10 = newline)
    len equ $ - msg              ; length of string

section .text
_start:
  ; write(stdout, msg, len)
  mov rax, 1      ; syscall: write
  mov rdi, 1      ; file descriptor: stdout
  mov rsi, msg    ; pointer to buffer
  mov rdx, len    ; buffer length
  syscall
  
  ; exit(0)
  mov rax, 60     ; syscall: exit
  xor rdi, rdi    ; status = 0
  syscall
