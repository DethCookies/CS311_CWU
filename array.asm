;Bentley Bowen
;I pledge that this submission is solely my work, and that I have neither given, nor received help from anyone.
;49820909
            segment .data
x           dw  -6, 14, 156
y           db  -4, -22, 15
result      dq  0
constant1   dq  -6
constant2   dq  -12
        segment .text
        global  main
main: ; Solves the mathmatics problem (-6 + y) - (x - 12) repeated for each instance in the arrays
   movsx rax, word [x]
   movsx rbx, byte [y]
   sub rbx, rax
   add rbx, [constant1]
   sub rbx, [constant2]
   add [result], rbx ; Index 0 of x&y and constant added to result
   
   movsx rax, word[x+2]
   movsx rbx, byte[y+1]
   sub rbx, rax
   add rbx, [constant1]
   sub rbx, [constant2]
   add [result], rbx ; Index 1 of x&y and constant added to result
   
   movsx rax, word[x+4]
   movsx rbx, byte[y+2]
   sub rbx, rax
   add rbx, [constant1]
   sub rbx, [constant2]
   add [result], rbx ; Index 2 of x&y and constant added to result
   
   xor rax, rax
   xor rbx, rbx ;Zeroing out registers rax and rbx
   ret
   
