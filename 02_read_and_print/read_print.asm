BITS 64

GLOBAL _start

section .data
  msg db "Enter your input: "
  len equ $ - msg          ; length of msg

section .bss
  buffer resb 128          ; reserve 128 bytes for input

section .text
_start:
  ; print "Enter your input: "
  mov rsi, msg             ; pointer to string
  mov rdx, len             ; string length
  call print
  
  ; read input into buffer
  call read
  ; rax now contains number of bytes read
  mov rsi, buffer          ; pointer to buffer
  mov rdx, rax             ; number of bytes read
  call print
  
  ; exit(0)
  mov rax, 60              ; syscall: exit
  xor rdi, rdi             ; status = 0
  syscall

; ------------------------------------------
; read: reads from stdin into buffer
; returns: rax = number of bytes read
; ------------------------------------------
read:
  mov rax, 0               ; syscall: read
  mov rdi, 0               ; fd = stdin
  mov rsi, buffer          ; pointer to buffer
  mov rdx, 128             ; max bytes
  syscall                  ; rax = bytes read
  ret

; ------------------------------------------
; print: writes rsi (buffer) of length rdx to stdout
; args:
;   rsi = pointer to buffer
;   rdx = length
; ------------------------------------------
print:
    mov rax, 1               ; syscall: write
    mov rdi, 1               ; fd = stdout
    syscall
    ret

