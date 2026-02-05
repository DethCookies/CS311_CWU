;Bentley Bowen
;I pledge that this submission is solely my work, and that I have neither given, nor received help from anyone.
;49820909

Segment .data
array dw 45, 15, 21, 38, 12, 8, 58, 29, 1, 88 ; Unsorted array

;Part 1 spesific 
swapped dw 0 ; Boolean, if a value in array has been modified = 1 otherwise = 0
i db 16 ;Double array length -4 to make easier to use when searching through array. i's end position.

;Part 2 spesific
left dw 0 ;Left bound of binary search
right dw 10 ;Right bound of binary search
num dw 38 ; The number we are looking for
ind dw -1 ; The index of the found number or -1 if no number was found.

Segment .text
Global main
main:

xor rax, rax
xor rbx, rbx


;Part 1: Array sorting


xor r8, r8
movsx r8, byte[i] ; r8 holds i end position.

do_loop: ; Do while swapped

xor rcx, rcx 
sub rcx, 2 ;Int i start postion. Resets every time array goes through


for: add rcx, 2 ;Do for value i/2.
cmp r8, rcx ;Loop conditional
jl end_for 

mov ax, [array+rcx] ;array[i]
mov bx, [array+rcx+2] ;array[i+1]
cmp ax, bx ;if condtional, (array[i]<array[i+1])
jl if ;if event, skip if statement 
mov [array+rcx], bx ; array[i] becomes stored(array[i+1])
mov [array+rcx+2], ax ; array[i+1] becomes stored(array[i])
bts word[swapped], 0 ; swapped = true
if:

jmp for ; For loop continue
end_for: ; End of for loop.

btr word[swapped], 0 ; Checks if true and resets to 0
jc do_loop ; If true restart loop.


;Part two, Binary Search
xor rax, rax ; Register RAX is left
xor rbx, rbx ; Register RBX is right
xor rcx, rcx ; Register RCX is middle
xor r9, r9 ;Register r9 is Array[middle]
xor r8, r8 ; Register R8 is num

;Assigning initial values.
mov r8w, [num]
mov ax, [left]
mov bx, [right]

while_searching: ; While right>left stay in the array
cmp bx, ax ; While conditional (right<left)
jl end_while_searching ; While event, jump to end of array
mov cx, ax ; middle = left
add cx, bx ; middle+=right
shr cx, 1 ; middle/=2
mov r9w, [rcx*2+array] ; array[middle]

cmp r9, r8 ; Switch statement options: same, greater than, and other
jz mid_num
jg left_side
jmp right_side

mid_num: ; Number is same index as mid
mov [ind], cx
jmp end_while_searching 

left_side: ; right becomes middle-1
mov bx, cx 
sub bx, 1 
jmp while_searching ; Continue

right_side: ; left becomes middle+1
mov ax, cx
add ax, 1

jmp while_searching ; Continue
end_while_searching:

;Zero out registers and return
xor rax, rax
xor rbx, rbx
xor rcx, rcx
xor r8, r8
xor r9, r9
ret

