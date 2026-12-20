; ==========================================================
;  STUDENT MARKS MANAGEMENT SYSTEM  (emu8086)
;  main.asm -> main program (menu + decision making)
;  Other files are LINKED using the include directive:
;     data.inc, user_login.inc, menu.inc, records.inc, stats.inc
; ==========================================================
include 'emu8086.inc'      ; ready-made helpers (PRINT, SCAN_NUM...)

org 100h
jmp start                  ; UNCONDITIONAL jump over data + procedures

; ---------- linked files (defined BEFORE they are used) ----------
include 'data.inc'
include 'user_login.inc'
include 'menu.inc'
include 'records.inc'
include 'stats.inc'

; ---------- emu8086.inc procedures we use ----------
DEFINE_SCAN_NUM
DEFINE_PRINT_NUM
DEFINE_PRINT_NUM_UNS
DEFINE_CLEAR_SCREEN

; ==================== PROGRAM STARTS HERE ====================
start:
    call user_login

menu_loop:                 ; ---- main LOOP of the program ----
    call disp_menu
    mov ah, 1              ; read one key
    int 21h
    call new_line
    call new_line

    ; ---- CONDITIONAL jumps: decide what the user chose ----
    cmp al, '1'
    je  opt_add
    cmp al, '2'
    je  opt_view
    cmp al, '3'
    je  opt_stats
    cmp al, '4'
    je  opt_exit

    print 'Invalid choice! Choose 1-4.'
    jmp opt_done

opt_add:
    call add_rec
    jmp opt_done
opt_view:
    call view_rec
    jmp opt_done
opt_stats:
    call disp_stats
    jmp opt_done

opt_done:
    call new_line
    call pause_key
    jmp menu_loop          ; UNCONDITIONAL jump back to menu

opt_exit:
    print 'Goodbye!'
    mov ah, 4Ch             ; return control to DOS
    int 21h
