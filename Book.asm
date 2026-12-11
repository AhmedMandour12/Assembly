
.model small
.stack 100h

.data

exitMsg db 13,10,'Press any key to return... $'
; Questions

q1 db '1. Do you enjoy detective stories?',13,10
   db '1. Yes',13,10
   db '2. No',13,10,'$'

q2 db 13,10,'2. Do you like solving mysteries?',13,10
   db '1. Yes',13,10
   db '2. No',13,10,'$'

q3 db 13,10,'3. Do you enjoy adventure stories?',13,10
   db '1. Yes',13,10
   db '2. No',13,10,'$'

q4 db 13,10,'4. Do you like fantasy worlds?',13,10
   db '1. Yes',13,10
   db '2. No',13,10,'$'

q5 db 13,10,'5. Do you enjoy stories about friendship?',13,10
   db '1. Yes',13,10
   db '2. No',13,10,'$'

q6 db 13,10,'6. Do you enjoy science fiction?',13,10
   db '1. Yes',13,10
   db '2. No',13,10,'$'

q7 db 13,10,'7. Do you like historical stories?',13,10
   db '1. Yes',13,10
   db '2. No',13,10,'$'

q8 db 13,10,'8. Do you enjoy emotional stories?',13,10
   db '1. Yes',13,10
   db '2. No',13,10,'$'

q9 db 13,10,'9. Do you like magical adventures?',13,10
   db '1. Yes',13,10
   db '2. No',13,10,'$'

q10 db 13,10,'10. Do you enjoy stories about animals?',13,10
    db '1. Yes',13,10
    db '2. No',13,10,'$'

q11 db 13,10,'18. Do you enjoy stories about life choices and different possibilities?',13,10
    db '1. Yes',13,10
    db '2. No',13,10,'$'

q12 db 13,10,'12. Do you enjoy horror stories?',13,10
    db '1. Yes',13,10
    db '2. No',13,10,'$'

q13 db 13,10,'13. Do you like stories about survival?',13,10
    db '1. Yes',13,10
    db '2. No',13,10,'$'

q14 db 13,10,'14. Do you enjoy philosophical stories?',13,10
    db '1. Yes',13,10
    db '2. No',13,10,'$'

q15 db 13,10,'15. Do you like stories about courage?',13,10
    db '1. Yes',13,10
    db '2. No',13,10,'$'

q16 db 13,10,'16. Do you enjoy stories with unexpected twists and secrets?',13,10
    db '1. Yes',13,10
    db '2. No',13,10,'$'
    
q17 db 13,10,'17. Do you enjoy stories about royal families, palace secrets?',13,10
    db '1. Yes',13,10
    db '2. No',13,10,'$'
    
; Messages

promptMsg db 13,10,'Choose 1 or 2: $'

resultMsg db 13,10,13,10
          db 'Your recommended books are:',13,10,'$'




; Books

book1 db '- Sherlock Holmes',13,10,'$'
book2 db '- And Then There Were None',13,10,'$'
book3 db '- Treasure Island',13,10,'$'
book4 db '- The Hobbit',13,10,'$'
book5 db '- Charlotte''s Web',13,10,'$'
book6 db '- The Time Machine',13,10,'$'
book7 db '- The Book Thief',13,10,'$'
book8 db '- Anne of Green Gables',13,10,'$'
book9 db '- The Chronicles of Narnia',13,10,'$'
book10 db '- Black Beauty',13,10,'$'
book11 db '- The Midnight Library',13,10,'$'
book12 db '- Dracula',13,10,'$'
book13 db '- Robinson Crusoe',13,10,'$'
book14 db '- The Little Prince',13,10,'$'
book15 db '- The Call of the Wild',13,10,'$'
book16 db '- None of This Is True',13,10,'$'
book17 db '- The Red Palace',13,10,'$'

; Answers

answer1 db 0
answer2 db 0
answer3 db 0
answer4 db 0
answer5 db 0
answer6 db 0
answer7 db 0
answer8 db 0
answer9 db 0
answer10 db 0
answer11 db 0
answer12 db 0
answer13 db 0
answer14 db 0
answer15 db 0
answer16 db 0
answer17 db 0




.code
PUBLIC Books
EXTRN PrintString:NEAR

Books proc near

   ; mov ax, @data
   ;mov ds, ax

    ; Q1
    mov dx, offset q1
    call PrintString
    call get_answer
    mov answer1, al

    ; Q2
    mov dx, offset q2
    call PrintString
    call get_answer
    mov answer2, al

    ; Q3
    mov dx, offset q3
    call PrintString
    call get_answer
    mov answer3, al

    ; Q4
    mov dx, offset q4
    call PrintString
    call get_answer
    mov answer4, al

    ; Q5
    mov dx, offset q5
    call PrintString
    call get_answer
    mov answer5, al

    ; Q6
    mov dx, offset q6
    call PrintString
    call get_answer
    mov answer6, al

    ; Q7
    mov dx, offset q7
    call PrintString
    call get_answer
    mov answer7, al

    ; Q8
    mov dx, offset q8
    call PrintString
    call get_answer
    mov answer8, al

    ; Q9
    mov dx, offset q9
    call PrintString
    call get_answer
    mov answer9, al

    ; Q10
    mov dx, offset q10
    call PrintString
    call get_answer
    mov answer10, al

    ; Q11
    mov dx, offset q11
    call PrintString
    call get_answer
    mov answer11, al

    ; Q12
    mov dx, offset q12
    call PrintString
    call get_answer
    mov answer12, al

    ; Q13
    mov dx, offset q13
    call PrintString
    call get_answer
    mov answer13, al

    ; Q14
    mov dx, offset q14
    call PrintString
    call get_answer
    mov answer14, al

    ; Q15
    mov dx, offset q15
    call PrintString
    call get_answer
    mov answer15, al

    ;Q16
    mov dx,offset q16
    call PrintString
    call get_answer
    mov answer16,al
    
    ;Q17 
    mov dx,offset q17
    call PrintString
    call get_answer
    mov answer17,al

    ; Recommendations

    mov dx, offset resultMsg
    call PrintString

    
    
    
    ; Book 1
    cmp answer1, '1'
    jne check2
    mov dx, offset book1
    call PrintString
   

check2:
    cmp answer2, '1'
    jne check3
    mov dx, offset book2
    call PrintString
    

check3:
    cmp answer3, '1'
    jne check4
    mov dx, offset book3
    call PrintString
    

check4:
    cmp answer4, '1'
    jne check5
    mov dx, offset book4
    call PrintString
   

check5:
    cmp answer5, '1'
    jne check6
    mov dx, offset book5
    call PrintString
    

check6:
    cmp answer6, '1'
    jne check7
    mov dx, offset book6
    call PrintString
    

check7:
    cmp answer7, '1'
    jne check8
    mov dx, offset book7
    call PrintString
    

check8:
    cmp answer8, '1'
    jne check9
    mov dx, offset book8
    call PrintString
    

check9:
    cmp answer9, '1'
    jne check10
    mov dx, offset book9
    call PrintString
    

check10:
    cmp answer10, '1'
    jne check11
    mov dx, offset book10
    call PrintString
    

check11:
    cmp answer11, '1'
    jne check12
    mov dx, offset book11
    call PrintString
    

check12:
    cmp answer12, '1'
    jne check13
    mov dx, offset book12
    call PrintString
    

check13:
    cmp answer13, '1'
    jne check14
    mov dx, offset book13
    call PrintString
    

check14:
    cmp answer14, '1'
    jne check15
    mov dx, offset book14
    call PrintString
   

check15:
    cmp answer15, '1'
    jne exit_program
    mov dx, offset book15
    call PrintString
    
check16:
    cmp answer16, '1'
    jne check17
    mov dx, offset book16
    call PrintString
    
check17:
    cmp answer17, '1'
    jne exit_program
    mov dx, offset book17
    call PrintString   

exit_program:
    mov dx,offset exitMsg
    call PrintString
    mov ah,08h
    int 21h
    ret

    Books endp


; user's answer

get_answer proc

    mov dx, offset promptMsg
    call PrintString

    mov ah, 01h
    int 21h

    ret

get_answer endp

end 

