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

  sti
  cld

  ; Set VGA text mode
  mov ax, 0x0003
  int 0x10
  
  ; Print welcome message
  mov si, message
  call print_string

  jmp halt

print_string:
  lodsb

  test al, al
  jz print_done

  mov ah, 0x0E
  mov bh, 0
  int 0x10

  jmp print_string

print_done:
  ret

halt:
  cli
  hlt
  jmp halt

message:
  db "Hello from PhanesOS", 13, 10, 0
  db 0

times 510 - ($ - $$) db 0
dw 0xAA55
