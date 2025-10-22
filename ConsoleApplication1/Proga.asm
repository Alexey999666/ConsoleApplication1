.486
.model flat, stdcall
Option casemap: none
include c:/masm32/include/user32.inc
include c:/masm32/include/kernel32.inc
includelib c:/masm32/lib/user32.lib
includelib c:/masm32/lib/kernel32.lib
include c:/masm32/macros/macros.asm
.data 
msg_title db "Результат", 0
A1 DB 54
A2 DB 5fh
A3 db 12
buffer db 128 dup(?)
format db "Сумма = %d",0
.const 
MB_OK equ 0
.code
start:
MOV AL, A1 
ADD AL, A2
ADD AL, A3
Invoke wsprintf, addr buffer, addr format, AL
Invoke MessageBox, 0, addr buffer, addr msg_title, MB_OK
Invoke ExitProcess, 0 
End start