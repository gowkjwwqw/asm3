.model small
.stack 100h
.386
.data
Student db 'Chistyakov Mihail 221', 0Dh, 0Ah, '$'

.code
start:
mov AX, @data
mov DS, AX
mov DX, offset Student
mov AH, 09h
int 21h

;Теперь задаём число в 32-битный регистр EAX, дабы оно уместилось
mov EAX, 65536
mov BL, 10
mov CX, 0

met:
;Обнуляем регистр EDX
xor EDX, EDX
;Выполняем деление, здесь EAX поделиться на EBX, частное сохранится в EAX, а остаток в EDX
div EBX

push EDX
inc CX

cmp EAX, 0
jnz met


met1:
pop EDX
call print
loop met1

mov AX, 4C00h
int 21h

print proc
mov AH, 02h
add DL, 30h
int 21h
ret
print endp

end start 