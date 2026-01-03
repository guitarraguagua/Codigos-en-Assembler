
mMenu MACRO m
    mov  dx, offset menu
    mov  ah, 9
    int  21h
    
ENDM


mLimpiarScreen MACRO
    mov  ah, 0
    mov  al, 3
    int  10H   

ENDM

;apila elemnts a array
Apilar MACRO
    mov si, offset ARRAY
    mov cx, count + 2
    
    loop1:
        mov dx,[si]
        
        mov ah,2
        int 21h

        inc si
        loop loop1
       
    mov ah,04ch
    int 21h
ENDM



;desapila element en array    
Desapilar MACRO
    mov si, offset ARRAY
    mov cx, count - 2
    
    loop2:
        mov dx,[si]
        
        mov ah,2
        int 21h

        inc si
        loop loop2
       
    mov ah,04ch
    int 21h
ENDM    

; imprime array
Imprimir MACRO
    mov si, offset ARRAY
    mov cx, count
    
    loop3:
        mov dx,[si]
        
        mov ah,2
        int 21h

        inc si
        loop loop3
       
    mov ah,04ch
    int 21h
ENDM

;invierte array
Invertir MACRO
    mov si, offset ARRAY
    mov cx, count
    
    loop4:
        mov dx,[si + 19] 
        
        mov ah,2
        int 21h
        
        dec si
        
        loop loop4
       
    mov ah,04ch
    int 21h
ENDM  
    

.model samll

.stack 100h

.data

menu db "Elija",13,10
     db "1. Apilar",13,10
     db "2. Desapilar",13,10
     db "3. Imprimir",13,10
     db "4. Invertida",13,10,'$'

ARRAY db 10 dup ('1', '2')

count = ($-ARRAY)

ELEMENT DB 'c',3


.code 
    mov ax,@data
    mov ds, ax 
    
    mLimpiarScreen
    mMenu menu
    
    mov ah,08
    int 21h
    
    cmp al, 49
    je mApilar
        
    cmp al, 50
    je mDesapilar
    
    
    cmp al,51
    je mImprimir
    
    cmp al, 52
    je mInvertir 
    
    mApilar:
        Apilar
 
    
    
    mDesapilar:
        Desapilar
 
    
    
    mImprimir:
        Imprimir

        
    mInvertir:
        Invertir

    
    mClean:
        mLimpiarScreen
        
    mMenus:
        mMenu m  
    
    
    
      
    
    

ret




