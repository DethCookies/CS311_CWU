;Bentley Bowen
;I pledge that this submission is solely my work, and that I have neither given, nor received help from anyone.
;49820909

segment     .data
a           db 1101b
b           db 1010b
size        db 7
result      dw 0

segment     .text
global      main
main:
;Solving problem 1010*1101

movsx       rax, byte[a]
movsx       rbx, byte[b]
xor         rcx, rcx            ; Zeroed out to keep from erroring on line 22 bit test.
mov         cl, [size]
for:        sub rcx, 1          ; size>=0 size--, loops through b jumping to continue on any zero
            jl end_for          ; If rcx/[size] is negative jump
            bt rbx, rcx         ;Tests to see if value at index is 1
            jnc continue
    
            shl rax, cl         ; Shifts left equal to [size] modified by loop
            add [result], rax   ; value collected in result with others
            movsx rax, byte[a]  ; Resets modifications to rax
    
            continue:
            jmp for             ;loop
    
end_for:                        ;end of file
                                ;Zero out registers and return
            xor rax, rax
            xor rbx, rbx
            xor rcx, rcx
            ret
