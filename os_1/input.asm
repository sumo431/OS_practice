[org 0x7c00]

mov ax, 0x0013
int 0x10

mov bl, 0x01

main_loop:
   mov ax, 0xa000
   mov es, ax
   xor di, di
   mov cx, 64000
   mov al, bl
fill_screen:
   mov [es:di], al
   inc di
   loop fill_screen

wait_for_key:
   mov ah, 0x00
   int 0x16
   
   inc bl
   jmp main_loop

times 510-($-$$) db 0
dw 0xaa55
