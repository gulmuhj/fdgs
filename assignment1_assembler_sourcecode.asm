section .data 

byte_v db 0x2A
word_v dw 0x1234
dword_v dd 0x12345678
qword_v dq 0x1122334455667788
first_n dq 125
second_n dq 8
signed_n dq -37
multiplier equ 3

section .bss

s_byte resq 1
s_word resq 1
s_dword resq 1
s_qword resq 1
s_first resq 1
s_second resq 1
sum resq 1
substract resq 1
multiply resq 1
division_q resq 1
division_r resq 1
signed resq 1

section .text
global main 
main:
    mov rbp, rsp; for correct debugging
movzx rax,byte[byte_v]
mov [s_byte],rax
 
movzx rax,word[word_v]
mov [s_word],rax

mov eax,[dword_v]
mov [s_dword],rax

mov rax,[qword_v]
mov [s_qword],rax

mov rax,[first_n]
mov [s_first],rax

mov rax,[second_n]
mov [s_second],rax


mov rax,[first_n]
add rax,[second_n]
mov [sum],rax

mov rax,[first_n]
sub rax,[second_n]
mov [substract],rax

mov rax,[first_n]
imul rax,[second_n]
mov [multiply],rax

mov rax,[first_n]
xor rdx,rdx
mov rcx,[second_n]
div rcx 
mov [division_q],rax
mov [division_r], rdx

mov rax,[signed_n]
add rax,[second_n]
mov [signed],rax 

ret

