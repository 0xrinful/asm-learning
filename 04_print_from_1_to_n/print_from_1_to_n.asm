BITS 64

GLOBAL _start

section .data
ln db 10 

section .bss
buffer resb 20          ; space to hold number as text

section .text
_start:
  mov r12, 1            ; counter from 1 to 15
  mov rbx, 10

loop_start:
  mov rax, r12          ; number to convert
  mov rdi, buffer
  add rdi, 20           ; point to end of buffer (we'll fill backwards)
  xor rcx, rcx          ; digit count

convert_loop:
  xor rdx, rdx          ; clear remainder
  div rbx               ; divide RAX by 10 → RAX=quotient, RDX=remainder
  add dl, '0'           ; convert remainder to ASCII
  dec rdi
  mov [rdi], dl         ; store digit
  inc rcx
  test rax, rax
  jnz convert_loop      ; loop until RAX == 0

  ; print the number (at [rdi], length rcx)
  mov rsi, rdi 
  mov rdx, rcx
  call println

  ; increment counter
  inc r12
  cmp r12, 15
  jle loop_start ; jump(loop) if rbx <= 15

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
