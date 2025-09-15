BITS 64

GLOBAL _start

section .data
ln db 10 

section .bss
digit resb 1

section .text
_start:
  mov rbx, 1
loop_start:
  ; convert number in RBX to ASCII char
  mov rax, rbx
  add al, '0'
  mov [digit], al

  ; print the digit
  mov rsi, digit 
  mov rdx, 1
  call println

  ; increment counter
  inc rbx
  cmp rbx, 5
  jle loop_start ; jump(loop) if rbx <= 5

  ; exit
  mov rax, 60
  xor rdi, rdi
  syscall

println:
  mov rax, 1
  mov rdi, 1
  syscall
  mov rax, 1
  mov rdi, 1
  mov rsi, ln
  mov rdx, 1
  syscall
  ret
