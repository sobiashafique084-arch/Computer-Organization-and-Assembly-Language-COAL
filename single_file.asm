
;   STUDENT MARKS MANAGEMENT SYSTEM  (emu8086)


; take parameter text,then it stores the addres of the string(message) in to load effective address(lea) and then pass the address 
;into dx and then for printing we are using ah to call dos   


 ;NUMBER=NUMBER*10+DIGIT KARNA SA NUMBER ASCII SA CONVERT HUTA HA NUMBER MA
 ;FROM DIGIT TO ASCII ADD
 ;FROM ASCII TO DIGIT SUB
 
 ;01h ,08h input 
 ;02h for printing 
 ;21h simple intrupt 


show macro text
    lea dx, text
    mov ah, 9
    int 21h
endm

.model small
.stack 100h

.data
mark_list db 10 dup(0)          
count     dw 0                  
num       dw 0                  
choice    db 0                 
top_marks db 0                  
top_roll  db 0                

msg_menu  db '================================',13,10
          db '   STUDENT MARKS MANAGEMENT',13,10
          db '================================',13,10
          db ' 1. Add student marks',13,10
          db ' 2. View all students',13,10
          db ' 3. Show highest marks',13,10
          db ' 4. Exit',13,10
          db '--------------------------------',13,10
          db ' Enter your choice: $'
msg_enter db 'Enter marks (0-100): $'
msg_full  db 'List is full (max 10)!$'
msg_bad   db 'Invalid! Marks must be 0 to 100.$'
msg_saved db 'Saved! Roll number = $'
msg_none  db 'No records yet.$'
msg_head  db 'Roll',9,'Marks',9,'Grade',13,10
          db '---------------------',13,10,'$'
msg_tab   db 9,'$'
msg_h1    db 'Highest marks : $'
msg_h2    db 'Roll number   : $'
msg_h3    db 'Grade         : $'
msg_100   db '100$'                ;to take string as a special character 
msg_wrong db 'Wrong choice! Enter 1 to 4.$'
msg_key   db 'Press any key to continue...$'
msg_bye   db 'Goodbye!$'

.code
; ------------------------ MAIN --------------------------
main proc
    mov ax, @data               ; data segment ka address
    mov ds, ax                  ; DS ko set karna zaroori hai

menu_loop:
    mov ax, 3                   ; set the screen into text mode and clears the screen 
    int 10h
    show msg_menu
    
    
    mov ah, 1                   ; read one key from keyboard convert it in ascii and then storing it in choice 
    int 21h
    mov choice, al               
    call new_line
    call new_line 
    

    cmp choice, '1'
    je  do_add
    cmp choice, '2'                    ; in this we are not storing the value in choice just updating the flag if equal then flage 
    
    je  do_view                        ;updated zf=1 
    cmp choice, '3'
    je  do_high
    cmp choice, '4'
    je  do_exit
    show msg_wrong
    jmp done

do_add:
    call add_marks
    jmp done
do_view:
    call view_marks
    jmp done
do_high:
    call find_high
    jmp done

done:
    call new_line
    call new_line
    call pause_key
    jmp menu_loop               ; back to menu

do_exit:
    show msg_bye
    mov ah, 4Ch                 ; return to DOS exit the code 
    int 21h
main endp

; ---------------------- PROCEDURES ----------------------
new_line proc near
    mov ah, 2
    mov dl, 13
    int 21h          ;funtion 2 prinnting the character in dl and then moving the curosor to the start and jumping on next line
    mov dl, 10
    int 21h
    ret                  ;returnig the control to the proceduree through stack from where it is started 
new_line endp 



pause_key proc near
    show msg_key
    mov ah, 7                   ; wait for a key and moving control back to procedure 
    int 21h
    ret
pause_key endp

; read a number from keyboard (till Enter) -> num
read_num proc near
    mov num, 0
rn_loop:
    mov ah, 1
    int 21h
    cmp al, 13                  ; Enter?
    je  rn_done
    cmp al, '0'
    jl  rn_loop                 ; ignore non-digits
    cmp al, '9'
    jg  rn_loop
    sub al, '0'
    mov ah, 0
    mov bx, ax                  ; bx = digit
    mov ax, num
    mov cx, 10
    mul cx                      ; ax = num * 10
    add ax, bx
    cmp ax, 100
    jle rn_save
    mov ax, 101                 ; too big -> keep invalid
rn_save:
    mov num, ax
    jmp rn_loop
rn_done:
    ret
read_num endp

; print the number in AL (0 to 100)
print_num proc near
    cmp al, 100
    jne pn_small
    show msg_100
    ret
pn_small:
    mov ah, 0
    mov bl, 10
    div bl                      ; al = tens, ah = ones
    mov bh, ah                  ; keep ones
    cmp al, 0
    je  pn_ones                 ; no tens digit -> skip
    add al, '0'
    mov dl, al
    mov ah, 2
    int 21h
pn_ones:
    add bh, '0'
    mov dl, bh
    mov ah, 2
    int 21h
    ret
print_num endp

; AL = marks -> prints grade letter
put_grade proc near
    cmp al, 80
    jge g_a
    cmp al, 60
    jge g_b
    cmp al, 40
    jge g_c
    mov dl, 'F'
    jmp g_show
g_a:
    mov dl, 'A'
    jmp g_show
g_b:
    mov dl, 'B'
    jmp g_show
g_c:
    mov dl, 'C'
g_show:
    mov ah, 2
    int 21h
    ret
put_grade endp

add_marks proc near
    cmp count, 10               ; list full?
    jl  add_ok
    show msg_full
    ret
add_ok:
    show msg_enter
    call read_num
    call new_line
    cmp num, 100
    jg  add_bad                 ; more than 100
    mov si, count
    mov ax, num
    mov mark_list[si], al       ; save marks
    inc count
    show msg_saved
    mov ax, count
    call print_num              ; roll number
    ret
add_bad:
    show msg_bad
    ret
add_marks endp

view_marks proc near
    cmp count, 0
    jne view_go
    show msg_none
    ret
view_go:
    show msg_head
    mov cx, count               ; loop runs "count" times
    mov si, 0
view_loop:
    mov ax, si
    inc ax                      ; roll = index + 1
    call print_num
    show msg_tab
    mov al, mark_list[si]
    call print_num              ; marks
    show msg_tab
    mov al, mark_list[si]
    call put_grade              ; grade
    call new_line
    inc si
    loop view_loop
    ret
view_marks endp

find_high proc near
    cmp count, 0
    jne hi_go
    show msg_none
    ret
hi_go:
    mov al, mark_list[0]        ; assume first is highest
    mov top_marks, al
    mov top_roll, 1
    mov cx, count
    mov si, 0
hi_loop:
    mov al, mark_list[si]
    cmp al, top_marks
    jbe hi_next                 ; not bigger -> skip
    mov top_marks, al           ; new highest
    mov ax, si
    inc ax
    mov top_roll, al
hi_next:
    inc si
    loop hi_loop

    show msg_h1
    mov al, top_marks
    call print_num
    call new_line
    show msg_h2
    mov al, top_roll
    call print_num
    call new_line
    show msg_h3
    mov al, top_marks
    call put_grade
    ret
find_high endp

end main