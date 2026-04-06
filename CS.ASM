        name    cs
        title   CS.COM--blank the Screen (CGA version)

;--- assemble: uasm -bin -Fo CS.COM CS.ASM
;
; Project Crew™ 12/6/2024

    .model tiny

modsel  equ 3d8h            ; CGA Mode-Select Register
evs     equ 0e9h            ; set Enable Video Signal bit 3
                            ; and 80x25 Alphanumeric Mode bit 0
dosint  equ 21h             ; DOS Function Request
inkey   equ 8               ; Read Keyboard function
endproc equ 4c00h           ; End Process function with Return code

    .code

    org 100h

start:
    mov dx, modsel          ; pick the Mode-Select reg
    xor al, al              ; clear Mode-Select reg to
    out dx, al              ; wipe off the screen
    mov ah, inkey           ; wait for key
    int dosint              ; call the DOS

    mov dx, modsel          ; pick the Mode-Select reg
    mov al, evs             ; set bits 0 and 3 for the
    out dx, al              ; EVS & 80x25 text mode to get it back
    mov ax, endproc         ; quit time
    int dosint              ; no more work

    end start
