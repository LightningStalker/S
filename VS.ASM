        name    vs
        page    55,132
        title   VS.COM--blank the Screen (EGA/VGA version)

; Project Crew™ 12/6/2024

        .MODEL tiny             ; Create VS.COM

status  equ     3dah            ; EGA/VGA Status register
attrib  equ     3c0h            ; ...         Attributes register

dosfunc equ     21h             ; DOS function call INT 21h
getkey  equ     8               ; getkey function, wait for keypress
exit    equ     4c00h           ; exit back to DOS


_TEXT   segment word public 'CODE'

        org     100h            ; .COM files always have
                                ; an origin of 100h

        assume  cs:_TEXT,ds:_TEXT,es:_TEXT,ss:_TEXT

blank   proc    near            ; entry point from MS-DOS

        mov     dx, status      ; read from graphics adapter status reg
        in      al, dx          ; switches into index mode
        mov     dx, attrib      ; trying to select a
        xor     al, al          ; "register" at index 0
        out     dx, al          ; will in most cases blank the display
                                ; while preserving screen contents
        mov     ah, getkey      ; wait for keyboard input
        int     dosfunc

        mov     dx, status      ; wakeup screen
        in      al, dx          ; similar to above
        mov     dx, attrib
        mov     al, 20h         ; except rindex 0x20
        out     dx, al

        mov     ax, exit        ; no more instructions
        int     dosfunc         ; exit to DOS

blank   endp


_TEXT   ends

        end     blank           ; defines entry point
