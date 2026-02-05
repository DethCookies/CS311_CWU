;Bentley Bowen
;I pledge that this submission is solely my work, and that I have neither given, nor received help from anyone.
;49820909

segment .data
a db 45,15,21,38,12,8,58,29,1,88 ;Unsorted array
size db 10 ; Size of array
val dq 0 ; Inputted value

;Formatting for print statments and scan
scanf_format db "%ld",0
printf_found db "Value %ld found in location %ld",0x0a,0
printf_notfound db "Value %ld not found in array",0x0a,0

segment .text
global main
global sort
global search
extern scanf
extern printf

; Bubble sort function
; Sorts the array with name a
; @input rcx, array being sorted
; @local rdx, r8 & r9, does not clear
sort:
segment .data
swapped dw 0 ;Local variable keeping track of bubble sort
segment .text

;Registers
;rcx = a
;rdx = i for for statement
;r8 = first value 
;r9 = second value and used to transport array size
xor r8, r8
xor r9, r9

;Prepare function frame
push rbp 
mov rbp, rsp
frame 1, 3, 3
sub rsp, frame_size

;While loop (swapped = 1)
while:
xor rdx, rdx 
;Inner for loop to loop through array i = 0; !i==size-2; i++
for:
mov r8b, [rdx+rcx]
mov r9b, [rdx+rcx+1]
cmp r8b, r9b
jle lesser ; if (first value < second value)jump
mov [rdx+rcx], r9b ; first value = second value (stored)
mov [rdx+rcx+1], r8b ; second value = first value (stored)
bts word[swapped], 0 ;Swapped = 1
lesser:

;for loop functions
inc rdx
mov r9b, [size]
sub r9b, 2
cmp rdx, r9
jz end_for
jmp for
end_for:

;while loop functions
btr word[swapped], 0 ; resets swapped and checkes to see if it is 1
jnc end_while
jmp while
end_while:

;Clean up frame and return
leave
ret 

;Search function
;@input rcx, is the value we are searching for
;@input rdx, is the array we are searching
;@Local r8 & r9, does not clear
;@output rax, is index of found value or -1 if not found
search:
;Registers
;rcx = value
;rdx = array
;r8 = increment
;r9 = size
xor r8, r8
xor r9, r9
mov r9b, [size]


;Setting up frame
push rbp
mov rbp, rsp
frame 2, 2, 3 ; rcx and rdx inputed; r8 and r9 local
sub rsp, frame_size

;for loop (i=0; i<size; i++)
for_array:
cmp [rdx+r8], cl
jnz continue ; if(!value==a[i]) jump to continue
mov rax, r8
inc rax
jmp found_it
continue:

;for loop functions
inc r8
cmp r8, r9; 
jz end_for_array
jmp for_array


end_for_array:; Failed to find
mov rax, -1
found_it:
leave
ret

;Main takes an array and uses the sort and search functions to
;find a value inputed by the user.
main:

;prep frame
push rbp
mov rbp, rsp
frame 0, 0, 3
sub rsp, frame_size

;call sort function
lea rcx, [a] ; Input array as rcx
call sort

;User input looking for an int
lea rcx, [scanf_format] 
lea rdx, [val]
call scanf

;Search function
mov rcx, [val]
lea rdx, [a]
call search


bt rax, 63 ;Check to see if output is negitive
jc negone
lea rcx, [printf_found] ; If found sets up found message and the index found
lea r8, [rax]
jmp end
negone:
lea rcx, [printf_notfound] ; If not found sets up a not found message
end:

mov rdx, [val]
call printf

; Zero out registers, clean frame, and return
xor rax,rax
xor rcx, rcx
xor rdx, rdx
xor r8, r8
xor r9, r9
leave
ret
