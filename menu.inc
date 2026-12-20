; ---------- menu.inc : screen helper procedures ----------
disp_menu proc
    call clear_screen
    printn '=============================='
    printn '   STUDENT MARKS MANAGEMENT   '
    printn '=============================='
    printn ' 1. Add student marks'
    printn ' 2. View all students'
    printn ' 3. Statistics'
    printn ' 4. Exit'
    printn '------------------------------'
    print  ' Your choice: '
    ret
disp_menu endp

new_line proc
    push ax
    push dx
    mov ah, 2
    mov dl, 13
    int 21h
    mov dl, 10
    int 21h
    pop dx
    pop ax
    ret
new_line endp

pause_key proc
    print 'Press any key to continue...'
    mov ah, 7
    int 21h
    ret
pause_key endp
