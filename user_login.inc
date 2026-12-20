; ---------- user_login.inc : password check ----------
; Gives 3 attempts. Uses a LOOP to compare 4 characters.
user_login proc
    mov bx, 3                  ; attempts left
login_try:
    call clear_screen
    print '=== STUDENT MANAGEMENT SYSTEM ==='
    call new_line
    call new_line
    print 'Enter password (1234): '
    mov cx, 4                  ; loop counter = 4 characters
    mov si, 0
    mov dh, 0                  ; dh = 0 means "all correct so far"
login_read:
    mov ah, 7                  ; read key without showing it
    int 21h
    cmp al, password[si]
    je  login_match            ; conditional jump
    mov dh, 1                  ; mismatch -> remember it
login_match:
    mov dl, '*'                ; show a star instead
    mov ah, 2
    int 21h
    inc si
    loop login_read            ; repeat 4 times

    cmp dh, 0
    je  login_done             ; password correct

    call new_line
    print 'Wrong password!'
    call new_line
    dec bx
    jnz login_wait             ; attempts left?
    print 'Too many attempts. Program closed.'
    mov ah, 4ch                ; exit to DOS
    int 21h
login_wait:
    call pause_key
    jmp login_try              ; unconditional jump: try again
login_done:
    ret
user_login endp
