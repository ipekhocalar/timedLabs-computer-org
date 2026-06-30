;;=============================================================
;; CS 2110 - Spring 2024
;; Timed Lab 3
;;=============================================================
;; Name: Ipek Hocalar
;;=============================================================

;; For this Timed Lab, you are asked to implement two subroutines: DIVIDE and MOD.


.orig x3000
    LD R6, STACK
    
    LD R0, A
    LD R1, B
    
    ;; Call DIVIDE
    ADD R6, R6, #-2
    STR R0, R6, 0
    STR R1, R6, 1
    
    JSR DIVIDE
    
    LDR R3, R6, 0
    ADD R6, R6, 2
    ST R3, ANSWER_DIV
    
    ;; Call MOD
    ADD R6, R6, #-2
    STR R0, R6, 0
    STR R1, R6, 1
    
    JSR MOD
    
    LDR R3, R6, 0
    ADD R6, R6, 2
    ST R3, ANSWER_MOD
    
    ; Answer should be found in ANSWER_DIV and ANSWER_MOD
    
    HALT

STACK .fill xF000
A .fill -20 ; Change this number for testing
B .fill 8 ; Change this number for testing
ANSWER_DIV .fill 0
ANSWER_MOD .fill 0

;;  In this file, you must implement the 'DIVIDE' and 'MOD' subroutines.


;; DIVIDE
;;
;; Pseudocode (from PDF):
;; 
;; DIVIDE(int a, int b) {
;;   int count = 0;
;;   while (a >= b) {
;;     a = a - b;
;;     count = count + 1;
;;   }
;;   return count;
;; }
;;

DIVIDE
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
    ; R0 = free, R1 = a, R2 = b, R3 = count , R4 = -b
    
    LDR R1, R5, #4  ; loading a into R1
    LDR R2, R5, #5  ; loading b into R2 
    AND R3, R3, #0  ; int count = 0
    
    ; while (a >= b)
    WHILE1
        NOT R4, R2   
        ADD R4, R4, #1 ; b = -b
		ADD	R0, R1, R4	; CC
		BRn ENDWHILE1

		ADD R1, R1, R4 ; a = a - b
		ADD R3, R3, #1 ; count = count + 1

		BR	WHILE1
    ENDWHILE1	NOP
    
    STR R3, R5, #3  ; stores count into return value
    
    ; RETURN
    RETURN_VAR1	NOP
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
    



;; MOD
;;
;; Pseudocode (from PDF):
;; 
;; MOD(int a, int b) {
;;   if (a < 0) {
;;     return mod(a + b, b);
;;   }
;;   if (a < b) {
;;     return a;
;;   }
;;   return mod(a - b, b);
;; }
;;

MOD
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
    ; R0 = return, R1 = a, R2 = b, R3 = a+b , R4 = a-b
    
    LDR R1, R5, #4  ; loading a into R1
    LDR R2, R5, #5  ; loading b into R2
    
    AND R0, R0, #0
    ADD R0, R1, #0
    
    ; if (a < 0)
    ADD	R1, R1, #0  ; CC
	    BRzp ENDIF1

		;return mod(a + b, b)
        ;CALLER- beginning
        ADD R3, R1, R2  ; a + b
        
        ADD R6, R6, #-1 ; incrementing SP
        STR R2, R6, #0  ; pushing b
                
        ADD R6, R6, #-1 ; incrementing SP
        STR R3, R6, #0  ; pushing a + b
                
        JSR MOD
                
         LDR R0, R6, #0 ; loads return value into R0 
         ADD R6, R6, #3 ; puts top of stack back
         STR R0, R5, #3  ; stores R0 at return in memory stack //change this if needed
         BR TEARNOP
        ; CALLER- end

	    BR ENDIF1
    ENDIF1	NOP
    
    ; if (a < b)
    NOT R4, R2   
    ADD R4, R4, #1 ; b = -b
	ADD	R3, R1, R4	; CC
	    BRzp ENDIF2
        
        ; AND R0, R0, #0
        ; ADD R0, R1, #0
        ; ST R3, ANSWER_MOD
        STR R1, R5, #3  ; stores a at return value ;return
		BR TEARNOP

		BR ENDIF2
    ENDIF2	NOP
    
    ; mod(a - b, b)
    ; CALLER- beginning
    NOT R4, R2   
    ADD R4, R4, #1  ; b = -b
	ADD	R4, R1, R4	; a - b

    ADD R6, R6, #-1 ; incrementing SP
    STR R2, R6, #0  ; pushing b
                
    ADD R6, R6, #-1 ; incrementing SP
    STR R4, R6, #0  ; pushing a - b
                
    JSR MOD
                
    LDR R0, R6, #0 ; loads return value into R0 
    ADD R6, R6, #3 ; puts top of stack back
    STR R0, R5, #3  ; stores R0 at return in memory stack 
    BR TEARNOP

    ; STACK TEARDOWN
    TEARNOP:
    
    ; RETURN_VAR1	NOP
    ; STR R0, R5, #3  ; stores R0 at return value
    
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

.end
