.model small
.stack 100h
.386

.code
start:
mov AX, 10
mov BX, 19

cmp AX, BX
js vr2

mov DX, BX
jmp short cont

cont:
mov AH, 4Ch
int 21h

vr2:
mov DX, AX
jmp short cont

end start