bits 16
org 0x7C00

start:
  ; Initialize CPU segments and stack
  cli

  xor ax, ax
  mov ds, ax
  mov es, ax
  mov ss, ax
  mov sp, 0x7C00

  mov [boot_drive], dl

  sti
  cld

  ; Set VGA text mode
  mov ax, 0x0003
  int 0x10

  ; Print welcome message
  mov si, message
  call print_string

  call disk_read

  jmp 0x0000:0x8000

  mov si, print_entry
  call print_string

keyboard_loop:
  ; read keyboard input
  mov ah, 0x00
  int 0x16

  ; handle enter
  cmp al, 13
  je new_line

  ; ignore non-character keys
  cmp al, 0
  je keyboard_loop

  ;print character
  call print_char

  jmp keyboard_loop

new_line:
  mov al, 13
  call print_char

  mov al, 10
  call print_char

  mov si, print_entry
  call print_string

  jmp keyboard_loop

print_char:
  mov ah, 0x0E
  mov bh, 0x00
  int 0x10
  ret

print_string:
  lodsb

  cmp al, 0
  je print_done

  call print_char
  jmp print_string

print_done:
  ret

message:
  db "PhanesOS v0.0.2", 13, 10
  db "Running in 16-bit Real Mode", 13, 10
  db "-----------------------------", 13, 10
  db "Keyboard initialized.", 13, 10, 13, 10
  db 0

print_entry:
  db "PhaneOS> ", 0

boot_drive:
  db 0

disk_read:
  ;set destination address (ES:BX)
  xor ax, ax
  mov es, ax
  mov bx, 0x8000

  ; configure BIOS disk read
  mov ah, 0x02
  mov al, 1
  mov ch, 0
  mov cl, 2
  mov dh, 0
  mov dl, [boot_drive]

  ; Read disk sector
  int 0x13

  jc disk_error

  ret

disk_error:
  mov si, disk_error_message
  call print_string

  cli

.halt:
  hlt
  jmp .halt

disk_error_message:
  db "Disk read error!", 13, 10, 0

times 510 - ($ - $$) db 0
dw 0xAA55
