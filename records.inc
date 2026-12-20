; ---------- records.inc : add + view students ----------

add_rec proc
    mov ax, rec_count
    cmp ax, 10
    jl  add_ok                 ; room left?
    print 'List is full (max 10 students)!'
    ret
add_ok:
    print 'Enter marks (0-100): '
    call scan_num              ; number comes back in CX
    call new_line
    cmp cx, 100
    jg  add_bad                ; more than 100 -> invalid
    cmp cx, 0
    jl  add_bad                ; less than 0   -> invalid
    mov bx, rec_count
    shl bx, 1                  ; bx = rec_count * 2 (each mark = 2 bytes)
    mov mark_list[bx], cx
    inc rec_count
    print 'Saved! Roll number = '
    mov ax, rec_count
    call print_num
    ret
add_bad:
    print 'Invalid marks! Must be between 0 and 100.'
    ret
add_rec endp

view_rec proc
    cmp rec_count, 0
    jne view_go
    print 'No records yet.'
    ret
view_go:
    printn 'Roll    Marks    Grade'
    printn '----------------------'
    mov cx, rec_count              ; loop runs "rec_count" times
    mov bx, 0                  ; index into marks array
    mov si, 1                  ; roll number
view_loop:
    push cx
    push bx
    push si
    mov ax, si
    call print_num
    print '       '
    mov ax, mark_list[bx]
    call print_num
    print '       '
    mov ax, mark_list[bx]
    call put_grade
    call new_line
    pop si
    pop bx
    pop cx
    add bx, 2
    inc si
    loop view_loop
    ret
view_rec endp

; AX = marks  -> prints A / B / C / F
put_grade proc
    cmp ax, 80
    jge grade_a
    cmp ax, 60
    jge grade_b
    cmp ax, 40
    jge grade_c
    print 'F'
    jmp grade_end
grade_a:
    print 'A'
    jmp grade_end
grade_b:
    print 'B'
    jmp grade_end
grade_c:
    print 'C'
grade_end:
    ret
put_grade endp
