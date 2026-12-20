; ---------- stats.inc : highest, lowest, total, average ----------
disp_stats proc
    cmp rec_count, 0
    jne stats_go
    print 'No records yet.'
    ret
stats_go:
    mov cx, rec_count
    mov bx, 0
    mov ax, mark_list[0]           ; ax = highest (start with first)
    mov dx, ax                 ; dx = lowest  (start with first)
    mov si, 0                  ; si = sum
stats_loop:
    mov di, mark_list[bx]
    add si, di
    cmp di, ax
    jle stats_nothigh          ; not bigger? skip
    mov ax, di
stats_nothigh:
    cmp di, dx
    jge stats_notlow           ; not smaller? skip
    mov dx, di
stats_notlow:
    add bx, 2
    loop stats_loop

    push si                    ; save sum
    push dx                    ; save lowest
    push ax                    ; save highest

    print 'Students : '
    mov ax, rec_count
    call print_num
    call new_line

    print 'Highest  : '
    pop ax
    call print_num
    call new_line

    print 'Lowest   : '
    pop ax
    call print_num
    call new_line

    print 'Total    : '
    pop ax
    push ax                    ; preserve total because print_num may change AX
    call print_num
    call new_line

    print 'Average  : '
    pop ax                     ; restore total for average calculation
    xor dx, dx
    mov bx, rec_count
    div bx                     ; ax = total / rec_count
    call print_num
    ret
disp_stats endp
