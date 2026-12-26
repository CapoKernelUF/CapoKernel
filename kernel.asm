BITS 16
ORG 0x0000
kernel_start:
    cli
    mov ax, cs
    mov ds, ax
    mov es, ax
    xor ax, ax
    mov ss, ax
    mov sp, 0x9000
    sti
      mov ax, 0x0003
      int 0x10

      mov si, ascii_b74
      call print_string

      mov al, 13
      call print_char
      mov al, 10
      call print_char

      mov si, msg_b19
      call print_string

      mov al, 13
      call print_char
      mov al, 10
      call print_char

      ; Attende N tick del timer BIOS (18.2 tick/s)
      mov ah, 0
      int 0x1A
      mov bx, dx
      add bx, 50
    .delay_wait_b20:
      mov ah, 0
      int 0x1A
      cmp dx, bx
      jb .delay_wait_b20

      mov si, msg_b57
      call print_string

      mov al, 13
      call print_char
      mov al, 10
      call print_char

    .shell_b23:
        mov si, msg_b24
      call print_string

      mov di, input_buffer
      call read_string

      ; Se input_buffer == "cmd_b27" allora esegui il blocco interno.
      mov si, input_buffer
      mov di, cmd_b27
      call string_equals
      test al, al
      jz .if_cmd_end_b27
        ; RAM totale in KB in EAX (32-bit) = convenzionale + estesa.
      int 0x12
      movzx ecx, ax
      mov ax, 0xE801
      int 0x15
      jc .ram_total_fallback_b28
      movzx eax, ax
      add eax, ecx
      movzx ebx, bx
      shl ebx, 6
      add eax, ebx
      jmp .ram_total_done_b28
    .ram_total_fallback_b28:
      mov ah, 0x88
      int 0x15
      jc .ram_total_conv_only_b28
      movzx eax, ax
      add eax, ecx
      jmp .ram_total_done_b28
    .ram_total_conv_only_b28:
      mov eax, ecx
    .ram_total_done_b28:
      ; EAX = RAM totale approssimativa in KB (32-bit).

      mov si, msg_b30
      call print_string

      call print_number32

      mov al, 13
      call print_char
      mov al, 10
      call print_char

   .if_cmd_end_b27:

      ; Se input_buffer == "cmd_b33" allora esegui il blocco interno.
      mov si, input_buffer
      mov di, cmd_b33
      call string_equals
      test al, al
      jz .if_cmd_end_b33
  
      mov al, 13
      call print_char
      mov al, 10
      call print_char

      mov si, msg_b37
      call print_string

      mov al, 13
      call print_char
      mov al, 10
      call print_char

   .if_cmd_end_b33:

      ; Se input_buffer == "cmd_b35" allora esegui il blocco interno.
      mov si, input_buffer
      mov di, cmd_b35
      call string_equals
      test al, al
      jz .if_cmd_end_b35
        mov si, ramvar
      call print_string

      mov al, 13
      call print_char
      mov al, 10
      call print_char

   .if_cmd_end_b35:

      ; Se input_buffer == "cmd_b45" allora esegui il blocco interno.
      mov si, input_buffer
      mov di, cmd_b45
      call string_equals
      test al, al
      jz .if_cmd_end_b45
        mov si, ascii_b59
      call print_string

      mov al, 13
      call print_char
      mov al, 10
      call print_char

   .if_cmd_end_b45:

      ; Se input_buffer == "cmd_b48" allora esegui il blocco interno.
      mov si, input_buffer
      mov di, cmd_b48
      call string_equals
      test al, al
      jz .if_cmd_end_b48
        mov si, msg_b50
      call print_string

      mov al, 13
      call print_char
      mov al, 10
      call print_char

   .if_cmd_end_b48:

      ; Se input_buffer == "cmd_b63" allora esegui il blocco interno.
      mov si, input_buffer
      mov di, cmd_b63
      call string_equals
      test al, al
      jz .if_cmd_end_b63
        mov si, msg_b65
      call print_string

      mov al, 13
      call print_char
      mov al, 10
      call print_char

    .wait_key_b64:
      xor ah, ah
      int 0x16
      cmp al, 115
      jne .wait_key_b64

    .shell_b67:
        mov ax, 0x0003
      int 0x10

      jmp .shell_b67

   .if_cmd_end_b63:

      ; Se input_buffer == "cmd_b73" allora esegui il blocco interno.
      mov si, input_buffer
      mov di, cmd_b73
      call string_equals
      test al, al
      jz .if_cmd_end_b73
        mov si, msg_b76
      call print_string

      mov al, 13
      call print_char
      mov al, 10
      call print_char

      mov si, ascii_b81
      call print_string

      mov al, 13
      call print_char
      mov al, 10
      call print_char

   .if_cmd_end_b73:

      ; Se input_buffer == "cmd_b88" allora esegui il blocco interno.
      mov si, input_buffer
      mov di, cmd_b88
      call string_equals
      test al, al
      jz .if_cmd_end_b88
        ; --- WiFi: scansiona reti e stampa i risultati ---
      mov si, wifi_msg_scan
      call print_string
      mov si, wifi_cmd_scan
      call serial_send_string
      call wifi_print_response
      mov al, 13
      call print_char
      mov al, 10
      call print_char

      mov al, 13
      call print_char
      mov al, 10
      call print_char

   .if_cmd_end_b88:

      ; Se input_buffer == "cmd_b94" allora esegui il blocco interno.
      mov si, input_buffer
      mov di, cmd_b94
      call string_equals
      test al, al
      jz .if_cmd_end_b94
        mov si, msg_b95
      call print_string

      ; --- WiFi: inizializza COM1 (0x3F8) a 115200 baud ---
      call serial_init
      mov si, wifi_cmd_rst
      call serial_send_string
      call wifi_wait_ok
      mov si, wifi_cmd_mode
      call serial_send_string
      call wifi_wait_ok

      mov al, 13
      call print_char
      mov al, 10
      call print_char

      mov si, msg_b98
      call print_string

      mov al, 13
      call print_char
      mov al, 10
      call print_char

   .if_cmd_end_b94:

      ; Se input_buffer == "cmd_b100" allora esegui il blocco interno.
      mov si, input_buffer
      mov di, cmd_b100
      call string_equals
      test al, al
      jz .if_cmd_end_b100
        call print_time

      mov al, 13
      call print_char
      mov al, 10
      call print_char

   .if_cmd_end_b100:

      ; Se input_buffer == "cmd_b105" allora esegui il blocco interno.
      mov si, input_buffer
      mov di, cmd_b105
      call string_equals
      test al, al
      jz .if_cmd_end_b105
        mov si, msg_b106
      call print_string

      mov al, 13
      call print_char
      mov al, 10
      call print_char

      mov si, msg_b108
      call print_string

      mov al, 13
      call print_char
      mov al, 10
      call print_char

      mov si, msg_b110
      call print_string

      mov al, 13
      call print_char
      mov al, 10
      call print_char

    .wait_key_b112:
      xor ah, ah
      int 0x16
      cmp al, 115
      jne .wait_key_b112

      ; --- RAM FS: crea file di testo note.txt ---
      mov si, ram_name_b114
      mov di, ram_text_b114
      call ramfs_create_text_file

   .if_cmd_end_b105:

      ; Se input_buffer == "cmd_b115" allora esegui il blocco interno.
      mov si, input_buffer
      mov di, cmd_b115
      call string_equals
      test al, al
      jz .if_cmd_end_b115
        ; --- RAM FS: stampa elenco file ---
      call ramfs_print_tree

   .if_cmd_end_b115:

      ; Se input_buffer == "cmd_b117" allora esegui il blocco interno.
      mov si, input_buffer
      mov di, cmd_b117
      call string_equals
      test al, al
      jz .if_cmd_end_b117
        ; --- MUSICA: La 4 (440,00 Hz) per 30 tick ---
      mov ax, 2711
      mov cx, 30
      call music_play_note

   .if_cmd_end_b117:

      ; Se input_buffer == "cmd_b119" allora esegui il blocco interno.
      mov si, input_buffer
      mov di, cmd_b119
      call string_equals
      test al, al
      jz .if_cmd_end_b119
        ; --- MUSICA: Mi 4 (329,63 Hz) per 8 tick ---
      mov ax, 3620
      mov cx, 8
      call music_play_note

      ; --- MUSICA: pausa 9 tick ---
      call music_stop_note
      mov cx, 9
      call music_wait_ticks

      ; --- MUSICA: Mi 4 (329,63 Hz) per 8 tick ---
      mov ax, 3620
      mov cx, 8
      call music_play_note

      ; --- MUSICA: pausa 9 tick ---
      call music_stop_note
      mov cx, 9
      call music_wait_ticks

      ; --- MUSICA: Mi 4 (329,63 Hz) per 16 tick ---
      mov ax, 3620
      mov cx, 16
      call music_play_note

      ; --- MUSICA: pausa 9 tick ---
      call music_stop_note
      mov cx, 9
      call music_wait_ticks

      ; --- MUSICA: Mi 4 (329,63 Hz) per 8 tick ---
      mov ax, 3620
      mov cx, 8
      call music_play_note

      ; --- MUSICA: pausa 9 tick ---
      call music_stop_note
      mov cx, 9
      call music_wait_ticks

      ; --- MUSICA: Mi 4 (329,63 Hz) per 8 tick ---
      mov ax, 3620
      mov cx, 8
      call music_play_note

      ; --- MUSICA: pausa 9 tick ---
      call music_stop_note
      mov cx, 9
      call music_wait_ticks

      ; --- MUSICA: Mi 4 (329,63 Hz) per 16 tick ---
      mov ax, 3620
      mov cx, 16
      call music_play_note

      ; --- MUSICA: pausa 9 tick ---
      call music_stop_note
      mov cx, 9
      call music_wait_ticks

      ; --- MUSICA: Mi 4 (329,63 Hz) per 8 tick ---
      mov ax, 3620
      mov cx, 8
      call music_play_note

      ; --- MUSICA: pausa 9 tick ---
      call music_stop_note
      mov cx, 9
      call music_wait_ticks

      ; --- MUSICA: Sol 4 (392,00 Hz) per 8 tick ---
      mov ax, 3043
      mov cx, 8
      call music_play_note

      ; --- MUSICA: pausa 9 tick ---
      call music_stop_note
      mov cx, 9
      call music_wait_ticks

      ; --- MUSICA: Do 4 (261,63 Hz) per 12 tick ---
      mov ax, 4560
      mov cx, 12
      call music_play_note

      ; --- MUSICA: pausa 9 tick ---
      call music_stop_note
      mov cx, 9
      call music_wait_ticks

      ; --- MUSICA: Re 4 (293,66 Hz) per 4 tick ---
      mov ax, 4063
      mov cx, 4
      call music_play_note

      ; --- MUSICA: pausa 9 tick ---
      call music_stop_note
      mov cx, 9
      call music_wait_ticks

      ; --- MUSICA: Mi 4 (329,63 Hz) per 32 tick ---
      mov ax, 3620
      mov cx, 32
      call music_play_note

   .if_cmd_end_b119:

      ; Se input_buffer == "cmd_b149" allora esegui il blocco interno.
      mov si, input_buffer
      mov di, cmd_b149
      call string_equals
      test al, al
      jz .if_cmd_end_b149
        ; --- Esegui EXE.ASM GREZZO (testo, NON compilato) da chiavetta USB fisica ---
      ; NON si fa jmp sul testo: il testo ASCII eseguito come codice darebbe crash.
      ; Si legge come testo e si interpreta riga per riga.
      call fs_find_and_run_exe_text

   .if_cmd_end_b149:

      jmp .shell_b23

  kernel_halt:
    cli
    hlt
    jmp kernel_halt
; =================================
; FUNZIONI DI STAMPA
; =================================
print_char:
    mov ah, 0x0E
    xor bh, bh
    int 0x10
    ret
print_string:
    lodsb
    test al, al
    jz .print_done
    call print_char
    jmp print_string
.print_done:
    ret
print_number:
    push bx
    push cx
    push dx
    push si
    xor cx, cx
    test ax, ax
    jnz .pn_convert
    mov al, '0'
    call print_char
    jmp .pn_done
.pn_convert:
.pn_loop:
    xor dx, dx
    mov bx, 10
    div bx
    push dx
    inc cx
    test ax, ax
    jnz .pn_loop
.pn_print:
    pop ax
    push cx
    add al, '0'
    call print_char
    pop cx
    loop .pn_print
.pn_done:
    pop si
    pop dx
    pop cx
    pop bx
    ret
print_number32:
    push ebx
    push ecx
    push edx
    push esi
    xor ecx, ecx
    test eax, eax
    jnz .pn32_convert
    mov al, '0'
    call print_char
    jmp .pn32_done
.pn32_convert:
.pn32_loop:
    xor edx, edx
    mov ebx, 10
    div ebx
    push edx
    inc ecx
    test eax, eax
    jnz .pn32_loop
.pn32_print:
    pop eax
    push ecx
    add al, '0'
    call print_char
    pop ecx
    loop .pn32_print
.pn32_done:
    pop esi
    pop edx
    pop ecx
    pop ebx
    ret
; =================================
; STAMPA ORA (HH:MM:SS) DA RTC BIOS
; =================================
bcd_to_bin:
    push bx
    mov bl, al
    and bl, 0x0F
    shr al, 4
    mov ah, 10
    mul ah
    add al, bl
    pop bx
    ret
print_time:
    mov ah, 0x02
    int 0x1A
    mov al, ch
    call bcd_to_bin
    mov bl, al
    mov al, cl
    call bcd_to_bin
    mov bh, al
    mov al, dh
    call bcd_to_bin
    mov dl, al
    movzx ax, bl
    call print_number
    mov al, ':'
    call print_char
    movzx ax, bh
    call print_number
    mov al, ':'
    call print_char
    movzx ax, dl
    call print_number
    ret
; =================================
; CONFRONTO STRINGHE
; =================================
string_equals:
.se_loop:
    mov al, [si]
    mov bl, [di]
    cmp al, bl
    jne .se_not_equal
    test al, al
    jz .se_equal
    inc si
    inc di
    jmp .se_loop
.se_equal:
    mov al, 1
    ret
.se_not_equal:
    xor al, al
    ret
; =================================
; LETTURA TASTIERA
; =================================
read_string:
    xor cx, cx
.read_next:
    xor ah, ah
    int 0x16
    cmp al, 13
    je .read_done
    cmp al, 8
    je .read_backspace
    cmp al, 32
    jb .read_next
    cmp cx, 127
    jae .read_next
    stosb
    inc cx
    mov ah, 0x0E
    int 0x10
    jmp .read_next
.read_backspace:
    cmp cx, 0
    je .read_next
    dec cx
    dec di
    mov al, 8
    call print_char
    mov al, ' '
    call print_char
    mov al, 8
    call print_char
    jmp .read_next
.read_done:
    xor al, al
    stosb
    mov al, 13
    call print_char
    mov al, 10
    call print_char
    ret
; =================================
; FILE SYSTEM RAM - max 8 file, solo in RAM
; =================================
ramfs_create_file:
    push ax
    push bx
    push si
    push di
    push cx
    mov al, [ramfs_file_count]
    cmp al, 8
    jae .ramfs_full
    xor ah, ah
    mov bx, ax
    shl bx, 5
    add bx, ramfs_names
    mov di, bx
    xor cx, cx
.ramfs_copy_name:
    lodsb
    stosb
    test al, al
    jz .ramfs_name_done
    inc cx
    cmp cx, 31
    jb .ramfs_copy_name
    xor al, al
    stosb
.ramfs_name_done:
    pop cx
    mov ax, [ramfs_file_count]
    xor ah, ah
    shl ax, 1
    mov bx, ax
    mov [ramfs_sizes + bx], cx
    mov al, [ramfs_file_count]
    inc al
    mov [ramfs_file_count], al
    mov si, ramfs_msg_created
    call print_string
    pop di
    pop si
    pop bx
    pop ax
    ret
.ramfs_full:
    pop cx
    pop di
    pop si
    pop bx
    pop ax
    mov si, ramfs_msg_full
    call print_string
    ret
ramfs_create_text_file:
    push si
    push di
    push cx
    xor cx, cx
.ramfs_len:
    cmp byte [di], 0
    je .ramfs_len_done
    inc di
    inc cx
    jmp .ramfs_len
.ramfs_len_done:
    pop di
    pop cx
    push cx
    call ramfs_create_file
    pop cx
    pop di
    pop si
    ret
ramfs_print_tree:
    push ax
    push bx
    push cx
    push si
    mov si, ramfs_msg_tree
    call print_string
    cmp byte [ramfs_file_count], 0
    jne .ramfs_tree_loop_start
    mov si, ramfs_msg_empty
    call print_string
    jmp .ramfs_tree_done
.ramfs_tree_loop_start:
    xor bx, bx
.ramfs_tree_loop:
    cmp bl, [ramfs_file_count]
    jae .ramfs_tree_done
    push bx
    mov al, '/'
    call print_char
    mov ax, bx
    shl ax, 5
    mov si, ramfs_names
    add si, ax
    call print_string
    mov si, ramfs_msg_sep
    call print_string
    pop bx
    push bx
    mov ax, bx
    shl ax, 1
    mov si, ramfs_sizes
    add si, ax
    mov ax, [si]
    call print_number
    mov si, ramfs_msg_bytes
    call print_string
    mov al, 13
    call print_char
    mov al, 10
    call print_char
    pop bx
    inc bx
    jmp .ramfs_tree_loop
.ramfs_tree_done:
    pop si
    pop cx
    pop bx
    pop ax
    ret
; =================================
; CERCA ED ESEGUE EXE.ASM GREZZO (TESTO, MAI COMPILATO)
; FAT12 da chiavetta USB FISICA. Prova 0x80,0x81,0x82,0x00.
; Lettura LBA INT 0x13 AH=0x42. Nessun jmp sul testo ASCII.
; Il testo viene interpretato riga per riga da exe_interp.
; =================================
fs_find_and_run_exe_text:
    cld
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    mov byte [fs_cur_drive], 0x80
    call fs_try_drive
    jc .fs_exe_found
    mov byte [fs_cur_drive], 0x81
    call fs_try_drive
    jc .fs_exe_found
    mov byte [fs_cur_drive], 0x82
    call fs_try_drive
    jc .fs_exe_found
    mov byte [fs_cur_drive], 0x00
    call fs_try_drive
    jc .fs_exe_found
    mov si, fs_msg_notfound
    call print_string
    jmp .fs_exe_done
.fs_exe_found:
    mov si, fs_msg_found
    call print_string
    call exe_interp_run
.fs_exe_done:
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
fs_try_drive:
    mov word [fs_load_offset], 0
    mov ax, 0
    call fs_read_lba_to_boot_buf
    jc .fs_try_fail
    cmp word [fs_boot_buf + 11], 512
    jne .fs_try_fail
    mov si, fs_boot_buf + 54
    mov di, fs_fat12_str
    mov cx, 5
    repe cmpsb
    jne .fs_try_fail
    mov ax, [fs_boot_buf + 14]
    mov [fs_reserved], ax
    mov al, [fs_boot_buf + 16]
    xor ah, ah
    mov [fs_num_fats], ax
    mov ax, [fs_boot_buf + 17]
    mov [fs_root_entries], ax
    mov ax, [fs_boot_buf + 22]
    mov [fs_sectors_per_fat], ax
    mov ax, [fs_num_fats]
    mul word [fs_sectors_per_fat]
    add ax, [fs_reserved]
    mov [fs_root_start], ax
    mov ax, [fs_root_entries]
    mov bx, 32
    mul bx
    add ax, 511
    mov bx, 512
    div bx
    mov [fs_root_sectors], ax
    mov cx, [fs_root_sectors]
    cmp cx, 14
    jbe .fs_root_ok
    mov cx, 14
.fs_root_ok:
    mov [fs_root_sectors], cx
    xor bx, bx
.fs_root_read_loop:
    cmp bx, [fs_root_sectors]
    jae .fs_root_read_done
    push bx
    mov ax, [fs_root_start]
    add ax, bx
    mov cx, bx
    shl cx, 9
    add cx, fs_root_buf
    call fs_read_lba
    pop bx
    jc .fs_try_fail
    inc bx
    jmp .fs_root_read_loop
.fs_root_read_done:
    xor bx, bx
.fs_scan_entry:
    mov ax, bx
    mov cx, 32
    mul cx
    mov si, fs_root_buf
    add si, ax
    cmp byte [si], 0x00
    je .fs_try_fail
    cmp byte [si], 0xE5
    je .fs_next_entry
    push si
    push bx
    mov di, fs_name_exe
    mov cx, 11
    repe cmpsb
    pop bx
    pop si
    je .fs_entry_found
.fs_next_entry:
    inc bx
    cmp bx, [fs_root_entries]
    jb .fs_scan_entry
    jmp .fs_try_fail
.fs_entry_found:
    mov ax, [si + 26]
    mov [fs_start_cluster], ax
    mov ax, [si + 28]
    mov [fs_file_size], ax
    mov ax, [si + 30]
    mov [fs_file_size + 2], ax
    mov ax, [fs_root_start]
    add ax, [fs_root_sectors]
    mov [fs_data_start], ax
    mov ax, [fs_start_cluster]
    sub ax, 2
    mov cl, [fs_boot_buf + 13]
    xor ch, ch
    mul cx
    add ax, [fs_data_start]
    mov cx, 16
.fs_load_loop:
    push ax
    push cx
    mov cx, [fs_load_offset]
    add cx, fs_file_buf
    call fs_read_lba
    pop cx
    pop ax
    jc .fs_try_fail
    add word [fs_load_offset], 512
    inc ax
    loop .fs_load_loop
    mov word [fs_load_offset], 0
    mov bx, fs_file_buf
    add bx, [fs_file_size]
    mov byte [bx], 0
    stc
    ret
.fs_try_fail:
    clc
    ret
fs_read_lba_to_boot_buf:
    mov cx, fs_boot_buf
fs_read_lba:
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    mov [fs_dap_lba], ax
    mov word [fs_dap_lba + 2], 0
    mov word [fs_dap_lba + 4], 0
    mov word [fs_dap_lba + 6], 0
    mov [fs_dap_buf_off], cx
    mov word [fs_dap_buf_seg], 0
    mov word [fs_dap_count], 1
    mov dl, [fs_cur_drive]
    mov si, fs_dap
    mov ah, 0x42
    int 0x13
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
fs_fat12_str: db "FAT12"
; =================================
; INTERPRETE EXE.ASM GREZZO
; Registri virtuali: exe_ax, exe_bx, exe_cx, exe_dx
; Supporta label:, label: db "...", mov, add, sub, cmp,
; jmp/je/jne/jz/jnz, call print_*, int 0x10/0x16, hlt/nop/cli/sti, ; commento
; Righe non riconosciute = ignorate (non crashano).
; =================================
exe_interp_run:
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    mov word [exe_ax], 0
    mov word [exe_bx], 0
    mov word [exe_cx], 0
    mov word [exe_dx], 0
    mov word [exe_si_ptr], 0
    mov si, fs_file_buf
    mov [exe_pc], si
exe_interp_next_line:
    mov si, [exe_pc]
    cmp byte [si], 0
    je exe_interp_done
    mov di, exe_line
    xor cx, cx
exe_copy_line:
    mov al, [si]
    cmp al, 0
    je exe_line_done
    cmp al, 13
    je exe_line_done
    cmp al, 10
    je exe_line_done
    cmp cx, 127
    jae exe_line_done
    mov [di], al
    inc si
    inc di
    inc cx
    jmp exe_copy_line
exe_line_done:
    mov byte [di], 0
    cmp byte [si], 13
    jne .exe_no_cr
    inc si
.exe_no_cr:
    cmp byte [si], 10
    jne .exe_no_lf
    inc si
.exe_no_lf:
    mov [exe_pc], si
    call exe_interp_line
    cmp byte [exe_halted], 1
    je exe_interp_done
    jmp exe_interp_next_line
exe_interp_done:
    mov byte [exe_halted], 0
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
exe_interp_line:
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    mov si, exe_line
    call exe_skip_spaces
    cmp byte [si], 0
    je .exe_line_ret
    cmp byte [si], ';'
    je .exe_line_ret
    mov di, si
.exe_find_colon:
    mov al, [di]
    cmp al, 0
    je .exe_no_label
    cmp al, ':'
    je .exe_has_label
    cmp al, ' '
    je .exe_no_label
    cmp al, 9
    je .exe_no_label
    inc di
    jmp .exe_find_colon
.exe_has_label:
    inc di
    mov si, di
    call exe_skip_spaces
    cmp byte [si], 'd'
    jne .exe_line_ret
    cmp byte [si+1], 'b'
    jne .exe_line_ret
    jmp .exe_line_ret
.exe_no_label:
    mov si, exe_line
    call exe_skip_spaces
    cmp word [si], 'hl'
    jne .exe_not_hlt
    cmp byte [si+2], 't'
    jne .exe_not_hlt
    mov byte [exe_halted], 1
    jmp .exe_line_ret
.exe_not_hlt:
    cmp word [si], 'no'
    jne .exe_not_nop
    cmp byte [si+2], 'p'
    je .exe_line_ret
.exe_not_nop:
    cmp word [si], 'cl'
    jne .exe_not_cli
    cmp byte [si+2], 'i'
    je .exe_line_ret
.exe_not_cli:
    cmp word [si], 'st'
    jne .exe_not_sti
    cmp byte [si+2], 'i'
    je .exe_line_ret
.exe_not_sti:
    cmp byte [si], 'j'
    jne .exe_not_jump
    call exe_do_jump
    jmp .exe_line_ret
.exe_not_jump:
    cmp word [si], 'in'
    jne .exe_not_int
    cmp byte [si+2], 't'
    jne .exe_not_int
    call exe_do_int
    jmp .exe_line_ret
.exe_not_int:
    cmp word [si], 'ca'
    jne .exe_not_call
    cmp word [si+2], 'll'
    jne .exe_not_call
    add si, 4
    call exe_skip_spaces
    cmp word [si], 'pr'
    jne .exe_line_ret
    cmp word [si+6], 'st'
    jne .exe_check_char
    mov si, [exe_si_ptr]
    call print_string
    jmp .exe_line_ret
.exe_check_char:
    cmp word [si+6], 'ch'
    jne .exe_check_num
    mov ax, [exe_ax]
    call print_char
    jmp .exe_line_ret
.exe_check_num:
    cmp word [si+6], 'nu'
    jne .exe_line_ret
    mov ax, [exe_ax]
    call print_number
    jmp .exe_line_ret
.exe_not_call:
    cmp word [si], 'mo'
    jne .exe_not_mov
    cmp byte [si+2], 'v'
    jne .exe_not_mov
    call exe_do_mov
    jmp .exe_line_ret
.exe_not_mov:
    cmp word [si], 'ad'
    jne .exe_not_add
    cmp byte [si+2], 'd'
    jne .exe_not_add
    call exe_do_addsub
    jmp .exe_line_ret
.exe_not_add:
    cmp word [si], 'su'
    jne .exe_not_sub
    cmp byte [si+2], 'b'
    jne .exe_not_sub
    call exe_do_addsub
    jmp .exe_line_ret
.exe_not_sub:
    cmp word [si], 'cm'
    jne .exe_line_ret
    cmp byte [si+2], 'p'
    jne .exe_line_ret
    call exe_do_cmp
.exe_line_ret:
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
exe_skip_spaces:
    cmp byte [si], ' '
    je .exe_sp
    cmp byte [si], 9
    je .exe_sp
    ret
.exe_sp:
    inc si
    jmp exe_skip_spaces
exe_parse_num:
    push bx
    push cx
    push dx
    call exe_skip_spaces
    cmp byte [si], 39
    je .exe_char_num
    cmp byte [si], '0'
    jne .exe_dec
    cmp byte [si+1], 'x'
    je .exe_hex
.exe_dec:
    xor ax, ax
.exe_dec_loop:
    mov bl, [si]
    cmp bl, '0'
    jb .exe_num_done
    cmp bl, '9'
    ja .exe_num_done
    sub bl, '0'
    xor bh, bh
    push bx
    mov bx, 10
    mul bx
    pop bx
    add ax, bx
    inc si
    jmp .exe_dec_loop
.exe_hex:
    add si, 2
    xor ax, ax
.exe_hex_loop:
    mov bl, [si]
    cmp bl, '0'
    jb .exe_num_done
    cmp bl, '9'
    jbe .exe_hex_digit
    cmp bl, 'a'
    jb .exe_num_done
    cmp bl, 'f'
    ja .exe_num_done
    sub bl, 'a'
    add bl, 10
    jmp .exe_hex_add
.exe_hex_digit:
    sub bl, '0'
.exe_hex_add:
    xor bh, bh
    push bx
    mov bx, 16
    mul bx
    pop bx
    add ax, bx
    inc si
    jmp .exe_hex_loop
.exe_char_num:
    inc si
    mov al, [si]
    xor ah, ah
    inc si
    cmp byte [si], 39
    jne .exe_num_done
    inc si
.exe_num_done:
    pop dx
    pop cx
    pop bx
    ret
exe_find_label:
    push ax
    push bx
    push cx
    push si
    push di
    mov si, fs_file_buf
.exe_find_loop:
    cmp byte [si], 0
    je .exe_find_fail
    push si
    mov di, exe_tmp
    call exe_skip_spaces
    mov bx, si
.exe_cmp_label:
    mov al, [di]
    cmp al, 0
    je .exe_cmp_ok
    cmp al, [bx]
    jne .exe_cmp_fail
    inc di
    inc bx
    jmp .exe_cmp_label
.exe_cmp_ok:
    cmp byte [bx], ':'
    jne .exe_cmp_fail
    pop si
    mov [exe_pc], si
    jmp .exe_find_done
.exe_cmp_fail:
    pop si
.exe_skip_to_eol:
    mov al, [si]
    cmp al, 0
    je .exe_find_fail
    inc si
    cmp al, 10
    je .exe_find_loop
    jmp .exe_skip_to_eol
.exe_find_fail:
.exe_find_done:
    pop di
    pop si
    pop cx
    pop bx
    pop ax
    ret
exe_do_jump:
    push ax
    push bx
    push si
    push di
    mov al, [si+1]
    cmp al, 'm'
    je .exe_jmp_always
    cmp al, 'e'
    je .exe_jmp_if_eq
    cmp al, 'z'
    je .exe_jmp_if_eq
    cmp al, 'n'
    je .exe_jmp_if_ne
    jmp .exe_jump_ret
.exe_jmp_always:
    jmp .exe_jump_take
.exe_jmp_if_eq:
    cmp word [exe_flags], 1
    jne .exe_jump_ret
    jmp .exe_jump_take
.exe_jmp_if_ne:
    cmp word [exe_flags], 1
    je .exe_jump_ret
.exe_jump_take:
    add si, 3
    cmp byte [si], 'p'
    je .exe_after_mn
    cmp byte [si-1], ' '
    je .exe_after_mn
    jmp .exe_after_mn
.exe_after_mn:
    call exe_skip_spaces
    mov di, exe_tmp
.exe_copy_lbl:
    mov al, [si]
    cmp al, 0
    je .exe_lbl_done
    cmp al, ' '
    je .exe_lbl_done
    cmp al, 13
    je .exe_lbl_done
    cmp al, 10
    je .exe_lbl_done
    cmp al, ';'
    je .exe_lbl_done
    mov [di], al
    inc si
    inc di
    jmp .exe_copy_lbl
.exe_lbl_done:
    mov byte [di], 0
    mov si, exe_tmp
    call exe_find_label
.exe_jump_ret:
    pop di
    pop si
    pop bx
    pop ax
    ret
exe_do_int:
    push ax
    add si, 3
    call exe_parse_num
    cmp ax, 0x10
    je .exe_int10
    cmp ax, 0x16
    je .exe_int16
    jmp .exe_int_ret
.exe_int10:
    mov ax, [exe_ax]
    cmp ah, 0x0E
    jne .exe_int_ret
    call print_char
    jmp .exe_int_ret
.exe_int16:
    xor ah, ah
    int 0x16
    mov [exe_ax], ax
.exe_int_ret:
    pop ax
    ret
exe_do_mov:
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    add si, 3
    call exe_skip_spaces
    mov al, [si]
    mov [exe_tmp], al
    mov al, [si+1]
    mov [exe_tmp+1], al
    mov byte [exe_tmp+2], 0
    add si, 2
    call exe_skip_spaces
    cmp byte [si], ','
    jne .exe_mov_ret
    inc si
    call exe_skip_spaces
    mov al, [si]
    cmp al, 'a'
    jb .exe_mov_num
    cmp al, 'z'
    ja .exe_mov_num
    cmp word [si], 'ax'
    je .exe_mov_from_ax
    cmp word [si], 'bx'
    je .exe_mov_from_bx
    cmp word [si], 'cx'
    je .exe_mov_from_cx
    cmp word [si], 'dx'
    je .exe_mov_from_dx
    cmp word [exe_tmp], 'si'
    jne .exe_mov_ret
    mov di, exe_tmp2
.exe_copy_src_lbl:
    mov al, [si]
    cmp al, 0
    je .exe_src_lbl_done
    cmp al, ' '
    je .exe_src_lbl_done
    cmp al, ';'
    je .exe_src_lbl_done
    mov [di], al
    inc si
    inc di
    jmp .exe_copy_src_lbl
.exe_src_lbl_done:
    mov byte [di], 0
    mov si, exe_tmp2
    call exe_find_db_string
    jmp .exe_mov_ret
.exe_mov_from_ax:
    mov ax, [exe_ax]
    jmp .exe_mov_store
.exe_mov_from_bx:
    mov ax, [exe_bx]
    jmp .exe_mov_store
.exe_mov_from_cx:
    mov ax, [exe_cx]
    jmp .exe_mov_store
.exe_mov_from_dx:
    mov ax, [exe_dx]
    jmp .exe_mov_store
.exe_mov_num:
    call exe_parse_num
.exe_mov_store:
    cmp word [exe_tmp], 'ax'
    je .exe_store_ax
    cmp word [exe_tmp], 'bx'
    je .exe_store_bx
    cmp word [exe_tmp], 'cx'
    je .exe_store_cx
    cmp word [exe_tmp], 'dx'
    je .exe_store_dx
    cmp word [exe_tmp], 'ah'
    je .exe_store_ah
    cmp word [exe_tmp], 'al'
    je .exe_store_al
    cmp word [exe_tmp], 'bh'
    je .exe_store_bh
    cmp word [exe_tmp], 'bl'
    je .exe_store_bl
    jmp .exe_mov_ret
.exe_store_ax:
    mov [exe_ax], ax
    jmp .exe_mov_ret
.exe_store_bx:
    mov [exe_bx], ax
    jmp .exe_mov_ret
.exe_store_cx:
    mov [exe_cx], ax
    jmp .exe_mov_ret
.exe_store_dx:
    mov [exe_dx], ax
    jmp .exe_mov_ret
.exe_store_ah:
    mov [exe_ax+1], al
    jmp .exe_mov_ret
.exe_store_al:
    mov [exe_ax], al
    jmp .exe_mov_ret
.exe_store_bh:
    mov [exe_bx+1], al
    jmp .exe_mov_ret
.exe_store_bl:
    mov [exe_bx], al
.exe_mov_ret:
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
exe_find_db_string:
    push ax
    push bx
    push cx
    push si
    push di
    mov di, si
    mov si, fs_file_buf
.exe_db_loop:
    cmp byte [si], 0
    je .exe_db_fail
    push si
    push di
    call exe_skip_spaces
    mov bx, si
.exe_db_cmp:
    mov al, [di]
    cmp al, 0
    je .exe_db_cmp_ok
    cmp al, [bx]
    jne .exe_db_cmp_fail
    inc di
    inc bx
    jmp .exe_db_cmp
.exe_db_cmp_ok:
    cmp byte [bx], ':'
    jne .exe_db_cmp_fail
    inc bx
    push bx
    mov si, bx
    call exe_skip_spaces
    cmp byte [si], 'd'
    jne .exe_db_not_db
    cmp byte [si+1], 'b'
    jne .exe_db_not_db
    add si, 2
    call exe_skip_spaces
    cmp byte [si], '"'
    je .exe_db_str
    cmp byte [si], 39
    je .exe_db_str
    mov di, exe_num_buf
    mov [exe_si_ptr], di
    jmp .exe_db_found
.exe_db_str:
    inc si
    mov [exe_si_ptr], si
    push si
.exe_db_find_end:
    mov al, [si]
    cmp al, 0
    je .exe_db_end_done
    cmp al, '"'
    je .exe_db_end_found
    cmp al, 39
    je .exe_db_end_found
    inc si
    jmp .exe_db_find_end
.exe_db_end_found:
    mov byte [si], 0
.exe_db_end_done:
    pop si
    jmp .exe_db_found
.exe_db_not_db:
    pop bx
.exe_db_cmp_fail:
    pop di
    pop si
    jmp .exe_db_next_line
.exe_db_found:
    pop di
    pop si
    jmp .exe_db_done
.exe_db_next_line:
    mov al, [si]
    cmp al, 0
    je .exe_db_fail
    inc si
    cmp al, 10
    je .exe_db_loop
    jmp .exe_db_next_line
.exe_db_fail:
.exe_db_done:
    pop di
    pop si
    pop cx
    pop bx
    pop ax
    ret
exe_do_addsub:
    push ax
    push bx
    push si
    mov bl, [si]
    add si, 3
    call exe_skip_spaces
    add si, 2
    call exe_skip_spaces
    cmp byte [si], ','
    jne .exe_add_ret
    inc si
    call exe_parse_num
    cmp bl, 'a'
    je .exe_add_it
    sub [exe_ax], ax
    jmp .exe_add_ret
.exe_add_it:
    add [exe_ax], ax
.exe_add_ret:
    pop si
    pop bx
    pop ax
    ret
exe_do_cmp:
    push ax
    push si
    add si, 3
    call exe_skip_spaces
    add si, 2
    call exe_skip_spaces
    cmp byte [si], ','
    jne .exe_cmp_ret
    inc si
    call exe_parse_num
    cmp [exe_ax], ax
    je .exe_cmp_eq
    mov word [exe_flags], 0
    jmp .exe_cmp_ret
.exe_cmp_eq:
    mov word [exe_flags], 1
.exe_cmp_ret:
    pop si
    pop ax
    ret
; =================================
; MUSICA - PC SPEAKER via PIT canale 2 + porta 0x61
; =================================
music_wait_ticks:
    push ax
    push bx
    push cx
    mov ah, 0
    int 0x1A
    mov bx, dx
    add bx, cx
.music_wait_loop:
    mov ah, 0
    int 0x1A
    cmp dx, bx
    jb .music_wait_loop
    pop cx
    pop bx
    pop ax
    ret
music_start_note:
    push ax
    push bx
    mov bx, ax
    mov al, 0xB6
    out 0x43, al
    mov ax, bx
    out 0x42, al
    mov al, ah
    out 0x42, al
    in al, 0x61
    or al, 0x03
    out 0x61, al
    pop bx
    pop ax
    ret
music_stop_note:
    push ax
    in al, 0x61
    and al, 0xFC
    out 0x61, al
    pop ax
    ret
music_play_note:
    push cx
    call music_start_note
    pop cx
    call music_wait_ticks
    call music_stop_note
    ret
; =================================
; WIFI - SERIALE COM1 + COMANDI AT
; =================================
serial_init:
    mov dx, 0x3FB
    mov al, 0x80
    out dx, al
    mov dx, 0x3F8
    mov al, 1
    out dx, al
    mov dx, 0x3F9
    xor al, al
    out dx, al
    mov dx, 0x3FB
    mov al, 0x03
    out dx, al
    mov dx, 0x3F9
    xor al, al
    out dx, al
    mov dx, 0x3FA
    mov al, 0xC7
    out dx, al
    mov dx, 0x3FC
    mov al, 0x0B
    out dx, al
    ret
serial_send_char:
    push dx
    push ax
.serial_wait_thr:
    mov dx, 0x3FD
    in al, dx
    test al, 0x20
    jz .serial_wait_thr
    pop ax
    mov dx, 0x3F8
    out dx, al
    pop dx
    ret
serial_send_string:
    lodsb
    test al, al
    jz .serial_send_crlf
    call serial_send_char
    jmp serial_send_string
.serial_send_crlf:
    mov al, 13
    call serial_send_char
    mov al, 10
    call serial_send_char
    ret
serial_send_raw:
    lodsb
    test al, al
    jz .serial_raw_done
    call serial_send_char
    jmp serial_send_raw
.serial_raw_done:
    ret
serial_recv_char:
    push dx
.serial_wait_data:
    mov dx, 0x3FD
    in al, dx
    test al, 1
    jz .serial_wait_data
    mov dx, 0x3F8
    in al, dx
    pop dx
    ret
wifi_wait_ok:
    push cx
    mov cx, 0
.wifi_ok_loop:
    call serial_recv_char
    cmp al, 'O'
    je .wifi_ok_maybe_k
    loop .wifi_ok_loop
    jmp .wifi_ok_done
.wifi_ok_maybe_k:
    call serial_recv_char
    cmp al, 'K'
    je .wifi_ok_done
    jmp .wifi_ok_loop
.wifi_ok_done:
    pop cx
    ret
wifi_wait_prompt:
    push cx
    mov cx, 0
.wifi_prompt_loop:
    call serial_recv_char
    cmp al, '>'
    je .wifi_prompt_done
    loop .wifi_prompt_loop
.wifi_prompt_done:
    pop cx
    ret
wifi_print_response:
    push cx
    mov cx, 2000
.wifi_resp_loop:
    call serial_recv_char
    call print_char
    cmp al, 'O'
    je .wifi_resp_maybe_k
    loop .wifi_resp_loop
    jmp .wifi_resp_done
.wifi_resp_maybe_k:
    call serial_recv_char
    call print_char
    cmp al, 'K'
    je .wifi_resp_done
    jmp .wifi_resp_loop
.wifi_resp_done:
    call print_char
    pop cx
    ret
; =================================
; SEZIONE DATI
; =================================
ascii_b74: db 32, 32, 95, 95, 95, 95, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 95, 95, 95, 95, 95, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 95, 95, 95, 32, 32, 95, 95, 95, 95, 32, 32, 13, 10, 32, 47, 32, 95, 95, 95, 124, 95, 95, 32, 95, 32, 95, 32, 95, 95, 32, 32, 32, 95, 95, 124, 95, 32, 32, 32, 95, 124, 95, 32, 95, 32, 95, 32, 95, 95, 32, 32, 47, 32, 95, 32, 92, 47, 32, 95, 95, 95, 124, 32, 13, 10, 124, 32, 124, 32, 32, 32, 47, 32, 95, 96, 32, 124, 32, 39, 95, 32, 92, 32, 47, 32, 95, 32, 92, 124, 32, 124, 47, 32, 95, 96, 32, 124, 32, 39, 95, 32, 92, 124, 32, 124, 32, 124, 32, 92, 95, 95, 95, 32, 92, 32, 13, 10, 124, 32, 124, 95, 95, 124, 32, 40, 95, 124, 32, 124, 32, 124, 95, 41, 32, 124, 32, 40, 95, 41, 32, 124, 32, 124, 32, 40, 95, 124, 32, 124, 32, 124, 32, 124, 32, 124, 32, 124, 95, 124, 32, 124, 95, 95, 95, 41, 32, 124, 13, 10, 32, 92, 95, 95, 95, 95, 92, 95, 95, 44, 95, 124, 32, 46, 95, 95, 47, 32, 92, 95, 95, 95, 47, 124, 95, 124, 92, 95, 95, 44, 95, 124, 95, 124, 32, 124, 95, 124, 92, 95, 95, 95, 47, 124, 95, 95, 95, 95, 47, 32, 13, 10, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 124, 95, 124, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 0
msg_b19: db 65, 118, 118, 105, 111, 32, 100, 105, 32, 67, 97, 112, 111, 75, 101, 114, 110, 101, 108, 32, 99, 111, 109, 112, 108, 101, 116, 97, 116, 111, 0
msg_b57: db 65, 118, 118, 105, 111, 32, 115, 104, 101, 108, 108, 46, 46, 46, 0
msg_b24: db 62, 0
msg_b30: db 76, 97, 32, 114, 97, 109, 32, 116, 111, 116, 97, 108, 101, 32, 105, 110, 32, 75, 66, 58, 32, 0
msg_b37: db 86, 97, 114, 105, 97, 98, 108, 105, 101, 32, 114, 97, 109, 118, 97, 114, 32, 115, 97, 108, 118, 97, 116, 111, 32, 99, 111, 110, 32, 115, 117, 99, 99, 101, 115, 115, 111, 32, 110, 101, 108, 108, 97, 32, 114, 97, 109, 0
ascii_b59: db 64, 35, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 42, 64, 32, 32, 32, 32, 32, 32, 32, 32, 32, 64, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 64, 64, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 64, 13, 10, 32, 64, 43, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 42, 64, 32, 32, 32, 32, 32, 32, 32, 64, 61, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 42, 35, 64, 64, 61, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 43, 37, 13, 10, 32, 32, 64, 43, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 42, 35, 64, 32, 32, 32, 32, 32, 64, 43, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 42, 42, 64, 32, 64, 61, 64, 64, 64, 64, 35, 35, 35, 35, 35, 35, 35, 35, 35, 43, 37, 13, 10, 32, 32, 32, 64, 43, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 35, 64, 64, 64, 64, 64, 64, 35, 35, 37, 35, 35, 35, 37, 37, 37, 37, 37, 37, 37, 37, 37, 35, 64, 32, 37, 64, 35, 45, 32, 32, 64, 35, 35, 35, 35, 35, 35, 35, 35, 35, 43, 64, 13, 10, 32, 32, 32, 32, 64, 43, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 64, 32, 32, 32, 32, 32, 45, 45, 32, 32, 32, 32, 32, 35, 32, 32, 32, 32, 32, 58, 42, 32, 32, 32, 32, 32, 42, 32, 32, 32, 32, 32, 32, 64, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 64, 13, 10, 32, 32, 32, 32, 64, 64, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 64, 32, 32, 37, 46, 32, 45, 45, 32, 32, 43, 32, 32, 37, 37, 35, 37, 58, 32, 58, 42, 32, 32, 64, 32, 32, 42, 32, 32, 32, 45, 32, 32, 64, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 64, 13, 10, 32, 32, 32, 32, 32, 64, 64, 42, 42, 42, 42, 42, 42, 42, 42, 42, 64, 32, 32, 37, 46, 32, 45, 45, 32, 32, 32, 32, 32, 37, 32, 32, 32, 32, 32, 58, 42, 32, 32, 64, 32, 32, 42, 32, 32, 32, 45, 32, 32, 64, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 64, 13, 10, 32, 32, 32, 32, 32, 32, 64, 37, 42, 42, 42, 42, 42, 42, 42, 42, 64, 32, 32, 58, 32, 32, 45, 45, 32, 32, 42, 32, 32, 35, 32, 32, 46, 32, 32, 58, 42, 32, 32, 64, 32, 32, 42, 32, 32, 32, 46, 32, 32, 64, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 37, 13, 10, 32, 32, 32, 32, 32, 32, 32, 64, 37, 42, 42, 42, 42, 42, 42, 42, 64, 42, 43, 43, 32, 32, 45, 45, 32, 32, 42, 32, 32, 37, 35, 43, 43, 43, 43, 42, 37, 43, 43, 64, 43, 43, 37, 35, 43, 43, 43, 43, 43, 64, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 37, 13, 10, 32, 32, 32, 32, 32, 32, 32, 32, 64, 35, 42, 42, 42, 42, 42, 42, 64, 32, 32, 32, 32, 32, 61, 64, 37, 37, 37, 46, 32, 32, 32, 32, 45, 64, 37, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 37, 37, 37, 37, 64, 37, 37, 64, 35, 42, 42, 42, 42, 42, 42, 37, 13, 10, 32, 32, 32, 32, 32, 32, 32, 32, 32, 64, 35, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 35, 32, 32, 32, 32, 32, 32, 35, 32, 32, 32, 32, 32, 58, 42, 32, 32, 32, 32, 32, 42, 32, 32, 32, 32, 32, 46, 58, 32, 32, 32, 32, 32, 32, 37, 42, 42, 42, 37, 13, 10, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 64, 35, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 64, 58, 32, 32, 37, 35, 35, 37, 32, 32, 61, 58, 32, 58, 42, 32, 32, 46, 32, 32, 42, 32, 32, 32, 32, 32, 32, 64, 46, 32, 45, 35, 35, 35, 37, 42, 42, 42, 37, 13, 10, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 64, 35, 42, 42, 42, 42, 42, 42, 42, 42, 42, 35, 45, 32, 32, 42, 32, 32, 35, 32, 32, 61, 58, 32, 58, 42, 32, 32, 46, 46, 46, 35, 32, 32, 32, 42, 42, 35, 64, 46, 32, 45, 45, 32, 32, 37, 42, 42, 42, 37, 13, 10, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 64, 35, 42, 42, 42, 42, 42, 42, 42, 42, 35, 45, 32, 32, 32, 32, 32, 35, 32, 32, 61, 58, 32, 58, 42, 32, 32, 32, 32, 32, 42, 32, 32, 46, 35, 42, 42, 64, 46, 32, 32, 32, 32, 32, 37, 42, 42, 42, 37, 13, 10, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 64, 35, 43, 43, 43, 43, 43, 43, 42, 37, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 42, 43, 42, 64, 64, 64, 64, 64, 64, 42, 43, 43, 42, 37, 13, 10, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 64, 35, 43, 43, 43, 43, 42, 61, 32, 32, 32, 32, 32, 35, 46, 32, 45, 61, 32, 46, 43, 32, 32, 32, 32, 32, 32, 64, 32, 32, 32, 32, 32, 45, 42, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 42, 37, 13, 10, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 64, 37, 42, 43, 43, 43, 42, 64, 35, 35, 43, 32, 32, 35, 46, 32, 45, 61, 32, 46, 64, 32, 32, 58, 37, 35, 35, 64, 32, 32, 37, 32, 32, 45, 42, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 42, 37, 13, 10, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 64, 37, 43, 43, 43, 42, 61, 32, 32, 32, 32, 32, 35, 46, 32, 45, 61, 32, 46, 64, 32, 32, 58, 61, 32, 32, 64, 32, 32, 37, 32, 32, 45, 42, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 42, 37, 13, 10, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 64, 37, 43, 43, 42, 61, 32, 32, 45, 32, 32, 35, 46, 32, 46, 46, 32, 46, 64, 32, 32, 46, 58, 32, 32, 64, 32, 32, 45, 32, 32, 45, 42, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 42, 37, 13, 10, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 64, 37, 43, 43, 64, 45, 45, 45, 45, 45, 37, 35, 45, 45, 45, 45, 42, 64, 37, 45, 45, 45, 45, 42, 64, 61, 45, 45, 45, 45, 64, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 42, 37, 13, 10, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 64, 37, 43, 61, 61, 61, 42, 37, 64, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 64, 37, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 43, 42, 37, 13, 10, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 64, 37, 61, 61, 43, 37, 64, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 64, 37, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 42, 64, 13, 10, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 64, 37, 61, 37, 64, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 64, 37, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 42, 64, 13, 10, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 64, 37, 64, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 64, 37, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 61, 42, 64, 13, 10, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 64, 64, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 0
msg_b50: db 77, 65, 32, 67, 79, 83, 65, 32, 84, 73, 32, 83, 65, 76, 84, 65, 32, 80, 69, 82, 32, 76, 65, 32, 84, 69, 83, 84, 65, 63, 32, 72, 79, 32, 83, 85, 68, 65, 84, 79, 32, 80, 69, 82, 32, 70, 65, 82, 69, 32, 81, 85, 69, 83, 84, 79, 32, 83, 73, 83, 84, 69, 77, 65, 32, 79, 80, 69, 82, 65, 84, 73, 86, 79, 32, 69, 32, 84, 85, 32, 80, 82, 69, 70, 69, 82, 73, 83, 67, 73, 32, 83, 84, 65, 82, 69, 32, 67, 79, 78, 32, 77, 73, 67, 82, 79, 83, 79, 70, 84, 63, 32, 83, 69, 73, 32, 73, 78, 67, 82, 69, 68, 73, 66, 73, 76, 69, 33, 0
msg_b65: db 86, 117, 111, 105, 32, 100, 97, 118, 118, 101, 114, 111, 32, 100, 105, 115, 116, 114, 117, 103, 103, 101, 114, 101, 32, 105, 108, 32, 75, 101, 114, 110, 101, 108, 63, 32, 112, 114, 101, 109, 105, 32, 83, 32, 112, 101, 114, 32, 99, 111, 110, 116, 105, 110, 117, 97, 114, 101, 0
msg_b76: db 195, 168, 32, 97, 116, 116, 117, 97, 108, 109, 101, 110, 116, 101, 32, 105, 110, 32, 117, 115, 111, 32, 67, 97, 112, 111, 75, 101, 114, 110, 101, 108, 32, 48, 46, 53, 46, 49, 0
ascii_b81: db 32, 32, 95, 95, 95, 95, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 95, 32, 32, 95, 95, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 95, 32, 13, 10, 32, 47, 32, 95, 95, 95, 124, 95, 95, 32, 95, 32, 95, 32, 95, 95, 32, 32, 32, 95, 95, 95, 32, 124, 32, 124, 47, 32, 47, 95, 95, 95, 32, 95, 32, 95, 95, 32, 95, 32, 95, 95, 32, 32, 32, 95, 95, 95, 124, 32, 124, 13, 10, 124, 32, 124, 32, 32, 32, 47, 32, 95, 96, 32, 124, 32, 39, 95, 32, 92, 32, 47, 32, 95, 32, 92, 124, 32, 39, 32, 47, 47, 32, 95, 32, 92, 32, 39, 95, 95, 124, 32, 39, 95, 32, 92, 32, 47, 32, 95, 32, 92, 32, 124, 13, 10, 124, 32, 124, 95, 95, 124, 32, 40, 95, 124, 32, 124, 32, 124, 95, 41, 32, 124, 32, 40, 95, 41, 32, 124, 32, 46, 32, 92, 32, 32, 95, 95, 47, 32, 124, 32, 32, 124, 32, 124, 32, 124, 32, 124, 32, 32, 95, 95, 47, 32, 124, 13, 10, 32, 92, 95, 95, 95, 95, 92, 95, 95, 44, 95, 124, 32, 46, 95, 95, 47, 32, 92, 95, 95, 95, 47, 124, 95, 124, 92, 95, 92, 95, 95, 95, 124, 95, 124, 32, 32, 124, 95, 124, 32, 124, 95, 124, 92, 95, 95, 95, 124, 95, 124, 13, 10, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 124, 95, 124, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 0
msg_b95: db 65, 118, 118, 105, 111, 32, 100, 101, 108, 32, 87, 105, 70, 73, 32, 105, 110, 32, 99, 111, 114, 115, 111, 46, 46, 46, 0
msg_b98: db 87, 105, 70, 73, 32, 65, 98, 105, 108, 105, 116, 97, 116, 111, 0
msg_b106: db 69, 83, 69, 67, 85, 90, 73, 79, 78, 69, 32, 66, 76, 79, 67, 67, 65, 84, 65, 33, 0
msg_b108: db 81, 85, 69, 83, 84, 79, 32, 67, 79, 77, 65, 78, 68, 79, 32, 80, 79, 84, 82, 69, 66, 66, 69, 32, 78, 79, 78, 32, 69, 83, 83, 69, 82, 69, 32, 83, 73, 67, 85, 82, 79, 33, 0
msg_b110: db 80, 101, 114, 32, 99, 111, 110, 99, 101, 100, 101, 114, 101, 32, 112, 101, 114, 109, 101, 115, 115, 105, 32, 100, 105, 32, 115, 99, 114, 105, 116, 116, 117, 114, 97, 32, 97, 118, 97, 110, 122, 97, 116, 97, 32, 112, 114, 101, 109, 101, 114, 101, 32, 105, 108, 32, 116, 97, 115, 116, 111, 32, 83, 0
ramvar: db 49, 0
cmd_b27: db 112, 114, 105, 110, 116, 32, 114, 97, 109, 0
cmd_b33: db 115, 97, 118, 101, 105, 110, 114, 97, 109, 118, 97, 114, 0
cmd_b35: db 99, 104, 101, 99, 107, 105, 110, 114, 97, 109, 118, 97, 114, 0
cmd_b45: db 97, 115, 99, 105, 105, 32, 112, 114, 105, 110, 116, 32, 103, 116, 97, 32, 54, 0
cmd_b48: db 105, 110, 115, 116, 97, 108, 108, 32, 119, 105, 110, 100, 111, 119, 115, 0
cmd_b63: db 100, 101, 110, 115, 116, 114, 111, 121, 32, 107, 101, 114, 110, 101, 108, 0
cmd_b73: db 107, 101, 114, 110, 101, 108, 32, 118, 101, 114, 115, 105, 111, 110, 0
cmd_b88: db 119, 105, 102, 105, 32, 115, 99, 97, 110, 0
cmd_b94: db 115, 116, 97, 114, 116, 32, 119, 105, 102, 105, 0
cmd_b100: db 115, 101, 110, 100, 32, 116, 105, 109, 101, 0
cmd_b105: db 114, 97, 109, 32, 99, 114, 101, 97, 116, 101, 32, 116, 101, 115, 116, 102, 105, 108, 101, 0
cmd_b115: db 82, 97, 109, 32, 115, 101, 101, 0
cmd_b117: db 98, 117, 122, 122, 32, 110, 111, 116, 101, 32, 116, 101, 115, 116, 0
cmd_b119: db 106, 105, 110, 103, 108, 101, 32, 98, 101, 108, 108, 115, 0
cmd_b149: db 97, 115, 115, 101, 109, 98, 108, 121, 32, 114, 117, 110, 0
ram_name_b114: db 110, 111, 116, 101, 46, 116, 120, 116, 0
ram_text_b114: db 67, 105, 97, 111, 44, 32, 115, 111, 110, 111, 32, 117, 110, 32, 102, 105, 108, 101, 32, 105, 110, 32, 82, 65, 77, 33, 0
  input_buffer:     times 128 db 0
  ramfs_file_count: db 0
  ramfs_names: times 256 db 0
  ramfs_sizes: times 16 dw 0
  ramfs_msg_created: db "File creato in RAM!", 13, 10, 0
  ramfs_msg_full: db "RAM FS piena (max 8 file)!", 13, 10, 0
  ramfs_msg_tree: db "Tree RAM FS:", 13, 10, 0
  ramfs_msg_empty: db "(nessun file)", 13, 10, 0
  ramfs_msg_sep: db " - ", 0
  ramfs_msg_bytes: db " byte", 0
  fs_name_exe: db "EXE     ASM"
  fs_msg_found: db "EXE.ASM trovato, eseguo (testo grezzo)...", 13, 10, 0
  fs_msg_notfound: db "EXE.ASM non trovato su USB/HD.", 13, 10, 0
  fs_cur_drive: db 0
  fs_reserved: dw 0
  fs_num_fats: dw 0
  fs_root_entries: dw 0
  fs_sectors_per_fat: dw 0
  fs_root_start: dw 0
  fs_root_sectors: dw 0
  fs_data_start: dw 0
  fs_start_cluster: dw 0
  fs_file_size: dw 0, 0
  fs_load_offset: dw 0
  fs_dap: db 16, 0
  fs_dap_count: dw 1
  fs_dap_buf_off: dw 0
  fs_dap_buf_seg: dw 0
  fs_dap_lba: dd 0, 0
  fs_boot_buf: times 512 db 0
  fs_root_buf: times 7168 db 0
  fs_file_buf: times 8192 db 0
  exe_pc: dw 0
  exe_ax: dw 0
  exe_bx: dw 0
  exe_cx: dw 0
  exe_dx: dw 0
  exe_si_ptr: dw 0
  exe_flags: dw 0
  exe_halted: db 0
  exe_line: times 128 db 0
  exe_tmp: times 32 db 0
  exe_tmp2: times 32 db 0
  exe_num_buf: times 8 db 0
  wifi_cmd_rst: db "AT+RST", 0
  wifi_cmd_mode: db "AT+CWMODE=1", 0
  wifi_cmd_status: db "AT+CWJAP?", 0
  wifi_cmd_scan: db "AT+CWLAP", 0
  wifi_cmd_disconnect: db "AT+CWQAP", 0
  wifi_cmd_close: db "AT+CIPCLOSE", 0
  wifi_cmd_send: db "AT+CIPSEND=128", 0
  wifi_cmd_join_prefix: db "AT+CWJAP=", 34, 0
  wifi_cmd_join_mid: db 34, 44, 34, 0
  wifi_cmd_join_suffix: db 34, 0
  wifi_cmd_tcp_prefix: db "AT+CIPSTART=", 34, "TCP", 34, 44, 34, 0
  wifi_cmd_tcp_suffix: db 34, 44, "80", 0
  wifi_http_get: db "GET ", 0
  wifi_http_tail: db " HTTP/1.0", 13, 10, 0
  wifi_http_host_hdr: db "Host: ", 0
  wifi_http_end: db 13, 10, 13, 10, 0
  wifi_msg_connected: db "WiFi: connesso!", 13, 10, 0
  wifi_msg_disconnected: db "WiFi: disconnesso.", 13, 10, 0
  wifi_msg_scan: db "Reti WiFi trovate:", 13, 10, 0
