bits 16
org 0x8000

start:
  mov si, message
  call print_string

halt:
  cli
  hlt
  jmp halt

print_string:
  lodsb
  
  cmp al, 0
  je print_done

  mov ah, 0x0E
  mov bh, 0
  int 0x10

  jmp print_string

print_done:
  ret

times 512 - ($ - $$) db 0

message:
  db "PhanesOS Stage2 is running!", 13, 10
  db "Multiple sectors loaded successfully", 13, 10
  db 0

times (512 * 8) - ($ - $$) db 0
