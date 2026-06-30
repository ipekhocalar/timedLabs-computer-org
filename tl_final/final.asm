;;=============================================================
;;  CS 2110 - Spring 2024
;;  Final Exam - STRNCPY
;;=============================================================
;;  Name: Ipek Hocalar
;;============================================================

;;  In this file, you must implement the 'STRNCPY' subroutine.
 

.orig x3000
    ;; You do not need to write anything here
    LD R6, STACK_PTR

    ;; Pushes arguments (dest, src, n)
    ADD R6, R6, -3
    LEA R0, DEST
    LEA R1, SRC
    LD R2, N
    STR R0, R6, 0
    STR R1, R6, 1
    STR R2, R6, 2
    JSR STRNCPY
    LDR R0, R6, 0
    ADD R6, R6, 4
    HALT
    STACK_PTR .fill xF000
    
    ;; You can change these values for debugging!
    SRC .stringz "CS 2110"
    N .fill 7 
    DEST .stringz "1332 Rocks!"
    .blkw 100


;;  STRNCPY Pseudocode  
;;  
;;  STRNCPY(dest (addr), src (addr), int n) {
;;      int index = 0;
;;      while (index < n && src[index] != '\0') {
;;          dest[index] = src[index];
;;          index++;
;;      }
;;      
;;      while (index < n) {
;;          dest[index] = '\0';
;;          index++;
;;      }
;;      return dest;

STRNCPY ;; Do not change this label! Treat this as like the name of the function in a function header.
    ;; Code your implementation for the STRNCPY subroutine here!
    ;; Don't forget to use the Calling Stack Convention!
    ADD R6, R6, #-4
    STR R7, R6, #2
    STR R5, R6, #1
    ADD R5, R6, #0
    ADD R6, R6, #-5
    STR R0, R5, #-1
    STR R1, R5, #-2
    STR R2, R5, #-3
    STR R3, R5, #-4
    STR R4, R5, #-5
    
    ;; YOUR CODE HERE
    ;============ DO WORK OF SUBROUTINE HERE ============
    ; R0 = dummie, R1 = dest (addr), R2 = src (addr), R3 = n, R4 = index
    
    LDR R1, R5, #4  ; loading dest (addr) into R1
    LDR R2, R5, #5  ; loading src (addr) into R2
    LDR R3, R5, #6  ; loading n into R3
    
    AND R4, R4, #0 ; int index = 0
    
;;  while (index < n && src[index] != '\0') {
;;      dest[index] = src[index];
;;      index++;
;;  }
    WHILE1
        LDR R1, R5, #4  ; loading dest (addr) into R1
        LDR R2, R5, #5  ; loading src (addr) into R2
        LDR R3, R5, #6  ; loading n into R3 ; NEW
        ; JUST IF
        ; if (index < n)
        NOT R0, R3; 
        ADD R0, R0, #1; ; -n
        ADD	R0, R4, R0  ; CC index-n
        	BRzp ENDWHILE1
        
        	;…[THEN part]…
        	; src[index] != '\0' 
        	ADD R0, R2, R4 ; src+index
        	LDR R0, R0, #0 ; dereference
        	ADD R0, R0, #0 ; CC
        	BRz ENDWHILE1 
        	
        	;…[WHILE body]…
        	
        	; dest[index] = src[index]
        	
        	ADD R0, R1, R4 ; dest + index
        	ADD R1, R2, R4 ; src + index ; R1 HAS CHANGED
        	LDR R1, R1, #0 ; R1 value
        	STR R1, R0, #0 ; storing
        
        	
        	
        	ADD R4, R4, #1 ; index++
		BR	WHILE1
    ENDWHILE1	NOP
    
;;   while (index < n) {
;;          dest[index] = '\0';
;;          index++;
;;      }


    WHILE2
        LDR R1, R5, #4  ; loading dest (addr) into R1
        LDR R2, R5, #5  ; loading src (addr) into R2
        LDR R3, R5, #6  ; loading n into R3 ; NEW
    
		NOT R0, R3; 
        ADD R0, R0, #1; ; -n
        ADD	R0, R4, R0  ; CC index-n
		BRzp ENDWHILE2

       
		;…[WHILE body]…
		; dest[index] = '\0'
		ADD R0, R1, R4 ; dest + index
		AND R1, R1, #0 ; careful R1 has changed
        STR R1, R0, #0 ;

		
		ADD R4, R4, #1 ; index++

		BR	WHILE2
    ENDWHILE2	NOP
    
    
    ;;  return dest;
    STR R1, R5, #3  ; stores R0 at return value
    
    
    ;===================== TEARDOWN =====================
    RETURN_VAR1	NOP
    ; STR R0, R5, #3  ; stores R0 at return value
    
    LDR R4, R5, #-5
    LDR R3, R5, #-4
    LDR R2, R5, #-3
    LDR R1, R5, #-2
    LDR R0, R5, #-1
    ADD R6, R5, #0
    LDR R5, R6, #1
    LDR R7, R6, #2
    ADD R6, R6, #3
    RET
.end