;Bentley Bowen
;I pledge that this submission is solely my work, and that I have neither given, nor received help from anyone.
;49820909
segment .data
x db -2, 4, 5 ; array of 3 values
y db -6 ; variable
quot dq 0 ; quotient
rem dq 0 ; remainder

segment .text
global main
main:
    ;Combine all values in the numerator then assign this value to rdx.
    movsx rax, byte[x] 
    movsx rbx, byte[x+1] 
    imul rbx ; Multiple first and second array value together
    movsx rbx, byte[x+2] 
    imul rbx ; Multiply the product of x[0] and x[1] with x[2]
    mov rdx, rax
    
    ;Combine all values in the denominator then assign them to rbx.
    movsx rax, byte[y]
    imul rax, rax ; Multiple y by itself
    movsx rbx, byte[y]
    imul rax, rbx ; Multiply y^2 by y to get y^3
    mov rbx, rax
    
    
    ;retreive the numerator from rdx to rax then devide it by the denominator retreived from rbx.
    mov rax, rdx ; All values in x multiplied together
    cqo
    idiv rbx ; rax devided by y^3
    mov [quot], rax 
    mov [rem], rdx
    
    ;If the quotient is positive assigned to r8 if negitive assigned to r9.
    cmovge r8, [quot]
    cmovl r9, [quot]
    
    ;Zeroing of registers and return
    xor rax, rax 
    xor rbx, rbx
    xor rdx, rdx
    xor r8, r8
    xor r9, r9
    ret
