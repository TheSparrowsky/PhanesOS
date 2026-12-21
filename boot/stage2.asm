bits 16
org 0x8000

start:
  mov si, message
  call print_string

  call detect_memory
  jc memory_error

  mov si, memory_success_message
  call print_string

  jmp halt

memory_error:
  mov si, memory_error_message
  call print_string

  jmp halt

memory_success_message:
  db "BIOS memory map detected", 13, 10, 0

memory_error_message:
  db "Failed to detect memory map.", 13, 10, 0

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

memory_map_count:
  dw 0

memory_map:
  times (24 * 64) db 0

detect_memory:
  xor ax, ax
  mov es, ax

  mov di, memory_map
  mov word [memory_map_count], 0

  xor ebx, ebx

.next_entry:
  mov eax, 0xE820
  mov edx, 0x534D4150
  mov ecx, 24

  mov dword [es:di + 20], 1

  int 0x15

  jc .error

  cmp eax, 0x534D4150
  jne .error

  cmp ecx, 20
  jb .error

  inc word [memory_map_count]

  test ebx, ebx
  jz .done

  cmp word [memory_map_count], 64
  jae .error

  add di, 24

  jmp .next_entry

.done:
  clc 
  ret

.error:
  stc 
  ret

times (512 * 8) - ($ - $$) db 0
