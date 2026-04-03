[org 0x7c00]

mov ax, 0x0013
int 0x10

mov ax, 0xa000
mov es, ax
xor di, di

mov cx, 64000
mov al, 0x2c

fill_loop:
   mov [es:di], al
   inc di
   loop fill_loop

jmp $

times 510-($-$$) db 0
dw 0xaa55
