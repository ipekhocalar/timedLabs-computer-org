    ;; STACK BUILD-UP -storing in memory
    ADD R6, R6, #-1 ; leave space for return value

    ADD R6, R6, #-1
    STR R7, R6, #0 ; store R7 at location R6 which is return address.

    ADD R6, R6, #-1
    STR R5, R6, #0 ; store R5 at location R6 which is old frame pointer.

    ADD R6, R6, #-1 ; make space for one local variable 
    ADD R5, R6, #0 ; Sets R5 to current top of stack

    ; save all the registers
    ADD R6, R6, #-5
    STR R0, R6, #0 ; saves R0
    STR R1, R6, #1 ; saves R1
    STR R2, R6, #2 ; saves R2
    STR R3, R6, #3 ; saves R3
    STR R4, R6, #4 ; saves R4    
    
    
    ;============ DO WORK OF SUBROUTINE HERE ============
    ; R0 = , R1 = , R2 = , R3 =  , R4 = 
    
    LDR R1, R5, #4  ; loading arg1 into R1
    LDR R2, R5, #5  ; loading arg2 into R2; 


    
    ; RETURN
    RETURN_VAR	NOP
    ; STR R0, R5, #3  ; stores R0 at return value
    
    ; STACK TEARDOWN -retreiving from memory + return a
    LDR R0, R5, #-5 ; Restore R4
    LDR R1, R5, #-4 ; Restore R3
    LDR R2, R5, #-3 ; Restore R2
    LDR R3, R5, #-2 ; Restore R1
    LDR R4, R5, #-1 ; Restore R0
        
    ADD R6, R5, #0 	; Restore SP
    LDR R5, R6, #1 	; Restore FP
    LDR R7, R6, #2 	; Restore RA
    ADD R6, R6, #3	; Pop RA,FP,1st local variable
    
    RET
    
    
    
    
    ;;CALLER BUILDUP & TEARDOWN
    
    ;function()
    ;CALLER- beginning
    ADD R1, R1, #1 ; value a in R1
    ADD R2, R2, #-2 ; value b R2
     
    ADD R6, R6, #-1 ; incrementing SP
    STR R2, R6, #0  ; pushing b
            
    ADD R6, R6, #-1 ; incrementing SP
    STR R1, R6, #0  ; pushing a
            
    JSR IS_PALINDROME
            
    LDR R0, R6, #0 ; loads return value into R0 
    ADD R6, R6, #3 ; puts top of stack back
    STR R0, R5, #3  ; stores R0 at return in memory stack //change this if needed
    ; CALLER- end