;Bentley Bowen
; All work I completed without help
;49820909

segment .data
;inputs
a dw 256
b db 127, -12, 89
;result
r dq 0

segment .text
global main
main:
;Solves the problem (a-b[0])+(a-b[1])+(a-b[2])

movsx rax, word[a]
movsx rbx, byte[b]
sub rax, rbx ;a-b[0]
mov [r], rax ;a-b[0]=129

movsx rax, word[a]
movsx rbx, byte[b+1]
sub rax, rbx
add [r], rax ; 129+a-b[1] = 129+268=397

movsx rax, word[a]
movsx rbx, byte[b+2]
sub rax, rbx
add [r], rax ; 397+a-b[2] = 397+167=564

;zero out registers
mov rax, 0
mov rbx, 0
ret
