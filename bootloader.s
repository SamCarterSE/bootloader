.code16
.global _start
.intel_syntax noprefix

start:
	mov ax, 0
	mov ds, ax
	mov ss, ax
	mov sp, 0x7c00
	cld

	mov si, OFFSET msg1
	call print_loop
	mov si, OFFSET msg2
	call print_loop

echo_loop:
	mov ah, 0x00
	int 0x16
	mov ah, 0x0E
	int 0x10
	
	cmp al, 13
	jne echo_loop

	mov al, 10
	int 0x10
	jmp echo_loop
	
print_loop:
	lodsb
	cmp al, 0
	je print_done
	mov ah, 0x0e
	int 0x10
	jmp print_loop

print_done:
	ret

msg1:
	.asciz "Hello this bootloader is created by Sam Carter.\r\n"

msg2:
	.asciz "created on 31/12/2026.\r\n"

.org 510
.byte 0x55, 0xAA
