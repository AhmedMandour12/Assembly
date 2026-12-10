
.model small
INCLUDE DEFINE.INC

.data

    EXTRN welcomeMsg:byte
    EXTRN prompt:byte
    EXTRN commandBuffer:byte
    
.code

Extrn ShowCommands:NEAR 
Extrn ExecuteCommand:Near
Extrn Login:Near
Extrn ReadInput:Near

PUBLIC KernelStart
Public PrintString
Public ShowPrompt
Public ClearScrean
Public ReadCommand
Public PrintChar
Public PrintNewLine
;===================
;Procedures
;=================
KernelStart PROC NEAR
    ;Mov AX,@data
    ;Mov DS,AX
    Call ClearScrean
    MOV DX,OFFSET welcomeMsg
    Call PrintString
    Call Login 
   
   
CommandLoop:
    Call ShowPrompt
    Call ReadCommand
    Call ExecuteCommand  
    CMP AL,1 ; if command == exit then mov AL,1
    JE KernalExit
    
    JMP CommandLoop 

KernalExit :   
    RET
    
KernelStart ENDP

PrintString PROC NEAR
    MOV AH,09H
    INT 21H

    RET
PrintString ENDP

ShowPrompt PROC NEAR
    MOV DX, OFFSET prompt
    call PrintString
    RET
ShowPrompt ENDP

PrintChar Proc Near
    Mov AH,02H
    INT 21H
    Ret
PrintChar ENDP

ReadCommand PROC NEAR
    Mov CX,COMMAND_SIZE-1
    Mov BX,OFFSET commandBuffer
    Mov DH,0
    Call ReadInput
    RET
    
ReadCommand ENDP

;After Clear Screen you should Show Any Message Like Welcome And Commands And Prompet >.<
ClearScrean Proc Near
    PUSH AX
    PUSH DX
    PUSH BX
    
    MOV AX,0003H        ; Mode 03h:clear
    INT 10H
    
    ;---------------------------------------------------------------------------------------------
    ; ---- Color number 0 (black) becomes purple ----
    MOV AX,1010H                ; AH=10h (palette services), AL=10h (set one DAC color register)
    MOV BX,0000H                ; BX = color number to change; 0 = black (the background)
    MOV DH,18                   ; DH = red amount (0..63)
    MOV CH,6                    ; CH = green amount; zero because purple has no green
    MOV CL,9                  ; CL = blue amount (0..63)
    INT 10H                     ; execute: color 0 is now red 42 + blue 42 = purple

    ; ---- Color number 7 (light gray) becomes white ----
    MOV AX,1010H                ; same service again (AX may be changed after the INT)
    MOV BX,0007H                ; color number 7 = light gray (default text color)
    MOV DH,63                   ; red at maximum
    MOV CH,63                   ; green at maximum
    MOV CL,63                   ; blue at maximum (all three at 63 = pure white)
    INT 10H                     ; execute: color 7 is now white
    ;-------------------------------------------------------------------
    
    
    
    ;Move Curser UP INT 10 AH 02
    MOV AH,02H
    MOV BH,00H ; Page0
    MOV DX,0000H
    INT 10H
    
    POP BX
    POP DX
    POP AX
    
    RET
ClearScrean ENDP

PrintNewLine PROC NEAR
   
    MOV DL, 13       
    Call PrintChar
    MOV DL, 10       
    Call PrintChar
    RET
PrintNewLine ENDP

end
