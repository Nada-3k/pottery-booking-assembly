.MODEL
.STACK 100H 



.DATA

MSG1 DB 0DH,0AH,"WELCOME TO POTTERY CLASS BOOKING SYSTEM! $"  
        
        
Menu DB 0DH,0AH,0DH,0AH,"1- SHOW ALL AVAILABLE POTTERY CLASSES:"
      DB 0DH,0AH,        "2- BOOKING POTTERY CLASS: "
      DB 0DH,0AH,        "3- CALCULATING TOTAL PRICE AND DISPLAY IT: " 
      DB 0DH,0AH,        "4- EXIT THE APPLICATION: $"  




MSG6 DB 0DH,0AH,0DH,0AH,"ENTER YOUR CHOICE: $"
MSG7 DB 0DH,0AH,"TO RETURN THE MENU PRESS ANY KEY: $"

MSG_NoCalc DB 0DH,0AH,'You Did Not Choose A Class Yet $'


  

POTTERY_LIST DB "                LIST OF THE AVALIBLE CLASSES FOR POTEERY:" ,0DH,0AH
DB "*************************************************************************",0DH,0AH
DB "**              **                  **            **                   **",0DH,0AH
DB "** Class Number **    Class Type    ** Instructor ** Price per Session **",0DH,0AH
DB "**              **                  **            **                   **",0DH,0AH  
DB "*************************************************************************",0DH,0AH
DB "**    C001      **  Beginner WHheel **  Ms.Layla  **       120 SAR     **",0DH,0AH
DB "*************************************************************************",0DH,0AH
DB "**    C002      **  Hand-building   **  Mr.Ahmed  **       100 SAR     **",0DH,0AH
DB "*************************************************************************",0DH,0AH
DB "**    C003      ** Glazing & Firing **  Ms.Noor   **       150 SAR     **",0DH,0AH
DB "*************************************************************************",0DH,0AH,"$" 

 
 
MSG_Sessions DB  0DH,0AH,'Enter Number Of Sessions: $'


MSG_MUMBER DB 0DH,0AH,"IF YOU ARE A MUMBER ENTER Yes <Y> OR No <N> TO GET 15% DISCOUNT! : $"
MSGTOT DB 0DH,0AH,"TOTAL PRICE IS: $"
MSG10 DB 0DH,0AH,"THANK YOU FOR YOUR REGISTRATION ,HOPE WE SEE YOU SOON! $"   
MSG11 DB 0DH,0AH,0DH,0AH,"your book now is pending... $"  
MSG12 DB 0DH,0AH,0DH,0AH,"your book now is completed... $"
MSG_WRONG_INPUT DB 0DH,0AH,'NOT A VALID INPUT!',0DH,0AH,'Press Any Key To Go Back: $'

       

NUM1 DW 15
NUM2 DW 100

Set_Price DW 0
Total DW 0
User_Choice1 DW 0


        
.CODE
MAIN PROC 
MOV AX,@DATA
MOV DS,AX

START: ;RETURN BACK
MOV AH,0
MOV AL,3
INT 10H 

MOV AH,9
LEA DX,MSG1
INT 21H

MOV AH,9
LEA DX,Menu
INT 21H



MOV AH,9
LEA DX,MSG6
INT 21H
  
MOV AH,1
INT 21H

        

CMP AL,"1"
JE LIST
CMP AL,"2"
JE BOOK
CMP AL,"3"
JE CALC
CMP AL,"4"
JE EXIT


MOV AH,9
LEA DX,MSG_WRONG_INPUT
INT 21H
  
MOV AH,1
INT 21H



JMP START

LIST: ;FIRST 
MOV AH,0
MOV AL,3
INT 10H 

MOV AH,9
LEA DX,POTTERY_LIST 
INT 21H

 
 
MOV AH,9
LEA DX,MSG7
INT 21H
  
MOV AH,1
INT 21H
JMP START;END FIRST

BOOK:   ;SECOUND
MOV AH,0
MOV AL,3
INT 10H
 

MOV AH,9
LEA DX,POTTERY_LIST 
INT 21H 
 
 
 
MOV AH,9
LEA DX,MSG6
INT 21H
 
CALL INDEC
 

MOV User_Choice1,AX  

MOV AH,9
LEA DX,MSG11
INT 21H
MOV AH,9
LEA DX,MSG7
INT 21H
  
MOV AH,1
INT 21H

 
JMP START;END SEC



CALC: ;THIRD

;Check if the user did not select a class
CMP User_Choice1,0
JE NoCalc

CALL CmpUserChoice ;To Get The seccion price

  
  
;Ask for how many Sessions
MOV AH,9
LEA DX,MSG_Sessions  
INT 21H 
;Take input
MOV AH,1
INT 21H


SUB AL,'0'     ; convert ASCII



;Start of MUL OPR 
MOV BL,AL 
MOV AX,Set_Price 
MUL BL
MOV Total,AX 
;End of MUL OPR 
 


;Check if the user is a mumber 
MOV AH,9
LEA DX,MSG_MUMBER  
INT 21H 
;Take input
MOV AH,1
INT 21H



CMP AL,'Y'
JE  MEMBER_CALC
CMP AL,'N'
JE NOT_MEM_CALC


MOV AH,9
LEA DX,MSG_WRONG_INPUT  
INT 21H

   
MOV AH,1
INT 21H                 

 JMP START
         
;END THIRD


 
 
 
NoCalc: ;No cacltions yet
MOV AH,9
LEA DX,MSG_NoCalc
INT 21H
;TO ENTER ANY KEY
MOV AH,9
LEA DX,MSG7
INT 21H
  
MOV AH,1
INT 21H
JMP START;END No Calcultioan
 



MEMBER_CALC:

MOV AX,Total
MUL NUM1
DIV NUM2
SUB Total,AX

MOV AH,9
LEA DX,MSGTOT  
INT 21H

MOV AX,Total
CALL OUTDEC

;TO ENTER ANY KEY  
MOV AH,9
LEA DX,MSG12
INT 21H 

MOV AH,9
LEA DX,MSG7
INT 21H 


  
MOV AH,1
INT 21H
JMP START

JMP START;END Member 
 

NOT_MEM_CALC:


MOV AH,9
LEA DX,MSGTOT  
INT 21H

MOV AX,Total
CALL OUTDEC

;TO ENTER ANY KEY
MOV AH,9
LEA DX,MSG12
INT 21H
  
MOV AH,1
INT 21H

JMP START;END Member 

 
EXIT:  ;FOURTH
MOV AH,9
LEA DX,MSG10
INT 21H 
    
MOV AH,4CH
INT 21H  

 

    MAIN ENDP   
 
 

CmpUserChoice PROC
    
CMP User_Choice1,1    
JE C001

CMP User_Choice1,2    
JE C002

CMP User_Choice1,3    
JE C003


C001:  ;120
MOV Set_Price,120
JMP RETRET

 
C002:  ;100
MOV Set_Price,100
JMP RETRET  

C003:  ;150
MOV Set_Price,150
JMP RETRET
    

RETRET:
    RET     
CmpUserChoice ENDP



INCLUDE INDEC.asm
INCLUDE OUTDEC.asm


END MAIN