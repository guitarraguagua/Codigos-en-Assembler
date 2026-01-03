
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.DATA
     
     fila1 dw "_","|","_","|","_"
     fila2 dw "_","|","_","|","_" 
     fila3 dw "_","|","_","|","_"
     
     movimiento db 2 DUP(?)
     
     turnos dw 0,1 
     
     jugadas db 1
     
     msgF db 'Ingrese la fila(1,2,3):$'
     
     msgC db 'Ingrese la columna(1,2,3):$'
     
     msgI db 'Jugada invalida$'
     
     msgVX db 'Gano el jugador x$'
     
     msgVO db 'Gano el jugador o$'
     
     contador db 0
     
     vicX db ?
     
     vicO db ? 
     
     O db ?
     
     X db ?   

.CODE 

    mov ax, @data
    mov ds, ax 
    
     mov dx,0
     mov ah, 2ch
     int 21h
    
     mov ax, 0
     mov al, dl
     mov bx, 2
     mov dx, 0
     div bx
     
     cmp dx, 0 ;Comparamos el numero aleatorio que se genero para saber si el numero es par o impaer
     je parN
     jne imparN
     
     parN:; Si es par incrementamos la variable O
     
     inc O 
     jmp salirP
     
     imparN:
     
     inc X ; Si es par incrementamos la variable X
     
     salirP:
     
     pop ax
     pop bx
     pop cx
     pop dx
    
randomPosX macro pfila1, pfila2, pfila3
    
    local seguirr
    local jFIla3
    local jFila2
    local jFila1
    local cambio
    local jColumna33
    local jColumna32
    local jColumna31
    local jColumna23
    local jColumna22
    local jColumna21
    local jColumna13
    local jColumna12
    local jColumna11
    
    seguirr:
    mov ah, 2ch
    int 21h
    
    cmp dl, 3 ;Comparamos el numero aleatorio para que sea entre 1 y 3
    jg seguirr;para que coloque la x en una fila aleatoria
    je jFila3
    
    cmp dl, 2
    je jFila2
    
    cmp dl, 1
    je jFila1
    
    jFila3:
         
         mov dx, 0
         mov ah, 2ch
         int 21h
         
         cmp dl, 3
         jg jFila3
         je jColumna33
         
         cmp dl, 2
         je jColumna32
         
         cmp dl, 1
         je jColumna31 
         
         jColumna33:
            
            mov si, offset pfila3
            add si, 8
            
            cmp [si], "_" ;Si la posicion donde se va poner tiene un _ es porque esta vacia por lo que puede colocar la x
            je cambio
            jne seguirr
         
         jColumna32:
         
            mov si, offset pfila3
            add si, 4
            
            cmp [si], "_"
            je cambio
            jne seguirr
         
         jColumna31:
         
            mov si, offset pfila3
            
            cmp [si], "_"
            je cambio
            jne seguirr   
         
   jFila2:
         
         mov dx, 0
         mov ah, 2ch
         int 21h
         
         cmp dl, 3
         jg jFila2
         je jColumna23
         
         cmp dl, 2
         je jColumna22
         
         cmp dl, 1
         je jColumna21
         
         jColumna23:
            
            mov si, offset pfila2
            add si, 8
            
            cmp [si], "_"
            je cambio
            jne seguirr
         
         jColumna22:
         
            mov si, offset pfila2
            add si, 4
            
            cmp [si], "_"
            je cambio
            jne seguirr
         
         jColumna21:
         
            mov si, offset pfila2
            
            cmp [si], "_"
            je cambio
            jne seguirr     
    
    jFila1:
         
         mov dx, 0
         mov ah, 2ch
         int 21h
         
         cmp dl, 3
         jg jFila1
         je jColumna13
         
         cmp dl, 2
         je jColumna12
         
         cmp dl, 1
         je jColumna11
         
         jColumna13:
            
            mov si, offset pfila1
            add si, 8
            
            cmp [si], "_"
            je cambio
            jne seguirr
         
         jColumna12:
         
            mov si, offset pfila1
            add si, 4
            
            cmp [si], "_"
            je cambio
            jne seguirr
         
         jColumna11:
         
            mov si, offset pfila1
            
            cmp [si], "_"
            je cambio
            jne seguirr 
       
    cambio:
    
        mov [si], "x"
    
    
    pop ax
    pop dx
    mov si, 0      

endm 

miJugada macro pfila1, pfila2, pfila3
    
    local inicio 
    local jFila3
    local jColumna33
    local jColumna32
    local jColumna31
    local jFila2
    local jColumna23
    local jColumna22
    local jColumna21
    local jFila1
    local jColumna13
    local jColumna12
    local jColumna11
    local cambio
    local volver
    local salirJ
    
    call printTablaInicial
    inicio:
    
    mov si, offset movimiento 
    
    mov dx,13 ;Esto es un salto de linea
    mov ah,2
    int 21h  
    mov dx,10
    mov ah,2
    int 21h
    mov dx,13
    mov ah,2
    int 21h  
    mov dx,10
    mov ah,2
    int 21h
    
    mov dx, 0 
    mov ax, 0
    lea dx, msgF
            
    mov ah, 09h
    int 21h
    
    mov dl, ' '
    mov ah, 2
    int 21h
       
    mov ah, 01h
    int 21h
    
    sub al, 48
    mov [si], al
    inc si
    
    mov dx,13
    mov ah,2
    int 21h  
    mov dx,10
    mov ah,2
    int 21h
     
    mov dx, 0 
    mov ax, 0
    lea dx, msgC
            
    mov ah, 09h
    int 21h
    
    mov dl, ' '
    mov ah, 2
    int 21h
    
    mov ah, 01h
    int 21h
    
    sub al, 48
    mov [si], al 
    
    mov si, 0
    mov si, offset movimiento
    
    cmp [si],3
    je jFila3
    
    cmp [si], 2
    je jFila2
    
    cmp [si], 1
    je jFila1
    
    jFila3:
        
        inc si
        
        cmp [si],3
        je jColumna33
        
        cmp [si], 2
        je jColumna32
        
        cmp [si], 1
        je jColumna31
        
        jColumna33:
            
            mov di, offset pfila3
            add di, 8
            
            cmp [di], "_" ;Si la posicion donde se va poner tiene un _ es porque esta vacia por lo que puede hacer el movimiento
            je cambio
            jne volver 
        
        jColumna32:
            
            mov di, offset pfila3
            add di, 4
            
            cmp [di], "_"
            je cambio
            jne volver 
            
        jColumna31:
            
            mov di, offset pfila3
            add di, 0
            
            cmp [di], "_"
            je cambio
            jne volver
     
     jFila2:
        
        inc si
        
        cmp [si],3
        je jColumna23
        
        cmp [si], 2
        je jColumna22
        
        cmp [si], 1
        je jColumna21
        
        jColumna23:
            
            mov di, offset pfila2
            add di, 8
            
            cmp [di], "_"
            je cambio
            jne volver 
        
        jColumna22:
            
            mov di, offset pfila2
            add di, 4
            
            cmp [di], "_"
            je cambio
            jne volver 
            
        jColumna21:
            
            mov di, offset pfila2
            add di, 0
            
            cmp [di], "_"
            je cambio
            jne volver        
     
     jFila1:
        
        inc si
        
        cmp [si],3
        je jColumna13
        
        cmp [si], 2
        je jColumna12
        
        cmp [si], 1
        je jColumna11
        
        jColumna13:
            
            mov di, offset pfila1
            add di, 8
            
            cmp [di], "_"
            je cambio
            jne volver 
        
        jColumna12:
            
            mov di, offset pfila1
            add di, 4
            
            cmp [di], "_"
            je cambio
            jne volver 
            
        jColumna11:
            
            mov di, offset pfila1
            add di, 0
            
            cmp [di], "_"
            je cambio
            jne volver
     
     cambio:
        
        mov [di], "o"
        jmp salirJ
     
     volver:
        
         mov ax, 3
         int 10h
         
         lea dx, msgI
     
         mov ah, 09h
         int 21h
         
         call printTablaInicial
         jmp inicio
     
     salirJ:
     pop ax
     pop dx    
        
endm

victoriaX macro cont, pfila1, pfila2, pfila3
    
    local victoria1x  
    local v1x
    local victoria2x
    local v2x
    local victoria3x
    local v3x
    local victoria4x
    local v4Fila3
    local victoria5x
    local v5Fila3
    local victoria6x
    local v6Fila3
    local victoria7x
    local v7Fila3
    local victoria8x
    local v8Fila3
    local jvictoriaX
    local salirV
    
    victoria1x: ;victoria de la primera fila
        
        mov si, 0
        mov si, offset pfila1
        
        
        v1x:
        
        cmp [si], "x"
        jne victoria2x
        add si, 4
        inc cont
        cmp cont, 3
        je  jvictoriaX
        jne v1x
        
    victoria2x: ;victoria de la segunda fila
        
        mov cont, 0
        mov si, 0
        mov si, offset pfila2
        
        
        v2x:
        
        cmp [si], "x"
        jne victoria3x
        add si, 4
        inc cont
        cmp cont, 3
        je  jvictoriaX
        jne v2x
    
    victoria3x:;victoria de la tercera fila
        
        mov cont, 0
        mov si, 0
        mov si, offset pfila3
        
        
        v3x:
        
        cmp [si], "x"
        jne victoria4x
        add si, 4
        inc cont
        cmp cont, 3
        je  jvictoriaX
        jne v3x
        
    victoria4x: ;victoria primera columna
        
        mov si, 0
        mov di, 0
        
        mov si, offset pfila1
        mov di, offset pfila2
        
        cmp [si], "x"
        jne victoria5x
        cmp [di], "x"
        jne victoria5x
        je v4Fila3
        
        v4Fila3:
            
            mov si, 0
            mov si, offset pfila3
            
            cmp [si], "x"
            jne victoria5x
            je jvictoriaX
    
    victoria5x:  ;victoria segunda columna
        
        mov si, 0
        mov di, 0
        
        mov si, offset pfila1
        mov di, offset pfila2
        
        add si, 4
        add di, 4
        
        cmp [si], "x"
        jne victoria6x
        cmp [di], "x"
        jne victoria6x
        je v5Fila3
        
        v5Fila3:
            
            mov si, 0
            mov si, offset pfila3 
            
            add si, 4
            
            cmp [si], "x"
            jne victoria6x
            je jvictoriaX
    
    victoria6x: ;victoria tercera columna
        
        mov si, 0
        mov di, 0
        
        mov si, offset pfila1
        mov di, offset pfila2
        
        add si, 8
        add di, 8
        
        cmp [si], "x"
        jne victoria7x
        cmp [di], "x"
        jne victoria7x
        je v6Fila3
        
        v6Fila3:
            
            mov si, 0
            mov si, offset pfila3 
            
            add si, 8
            
            cmp [si], "x"
            jne victoria7x
            je jvictoriaX
    
    victoria7x:  ;victoria de la diagonal creciente
        
        mov si, 0
        mov di, 0
        
        mov si, offset pfila1
        mov di, offset pfila2
        
        add di, 4
        
        cmp [si], "x"
        jne victoria8x
        cmp [di], "x"
        jne victoria8x
        je v7Fila3
        
        v7Fila3:
            
            mov si, 0
            mov si, offset pfila3 
            
            add si, 8
            
            cmp [si], "x"
            jne victoria8x
            je jvictoriaX
    
    victoria8x:  ;victoria de la diagonal decreciente
        
        mov si, 0
        mov di, 0
        
        mov si, offset pfila1
        mov di, offset pfila2
        
        add si, 8
        add di, 4
        
        cmp [si], "x"
        jne salirV
        cmp [di], "x"
        jne salirV
        je v8Fila3
        
        v8Fila3:
            
            mov si, 0
            mov si, offset pfila3
            
            cmp [si], "x"
            jne salirV
            je jvictoriaX
        
    jvictoriaX: ;En caso de ganar imprime el mensaje
        
        mov ax, 3
        int 10h
        
        inc vicX
        
        mov dx, 0 
        mov ax, 0
        lea dx, msgVX
                
        mov ah, 09h
        int 21h                   
    
    salirV:
        
        pop ax
        pop dx                   
                                     
endm

victoriaO macro cont, pfila1, pfila2, pfila3
    
    local victoria1o  
    local v1o
    local victoria2o
    local v2o
    local victoria3o
    local v3o
    local victoria4o
    local v4Fila3o
    local victoria5o
    local v5Fila3o
    local victoria6o
    local v6Fila3o
    local victoria7o
    local v7Fila3o
    local victoria8o
    local v8Fila3o
    local jvictoriaO
    local salirVO
    
    victoria1o:  ;victoria de la primera fila
        
        mov cont, 0
        mov si, 0
        mov si, offset pfila1
        
        
        v1o:
        
        cmp [si], "o"
        jne victoria2o
        add si, 4
        inc cont
        cmp cont, 3
        je  jvictoriaO
        jne v1o
        
    victoria2o: ;victoria de la segunda fila
        
        mov cont, 0
        mov si, 0
        mov si, offset pfila2
        
        
        v2o:
        
        cmp [si], "o"
        jne victoria3o
        add si, 4
        inc cont
        cmp cont, 3
        je  jvictoriaO
        jne v2o
    
    victoria3o: ;victoria de la tercera fila
        
        mov cont, 0
        mov si, 0
        mov si, offset pfila3
        
        
        v3o:
        
        cmp [si], "o"
        jne victoria4o
        add si, 4
        inc cont
        cmp cont, 3
        je  jvictoriaO
        jne v3o
        
    victoria4o: ;victoria primera columna
        
        mov si, 0
        mov di, 0
        
        mov si, offset pfila1
        mov di, offset pfila2
        
        cmp [si], "o"
        jne victoria5o
        cmp [di], "o"
        jne victoria5o
        je v4Fila3o
        
        v4Fila3o:
            
            mov si, 0
            mov si, offset pfila3
            
            cmp [si], "o"
            jne victoria5o
            je jvictoriaO
    
    victoria5o:  ;victoria segunda columna
        
        mov si, 0
        mov di, 0
        
        mov si, offset pfila1
        mov di, offset pfila2
        
        add si, 4
        add di, 4
        
        cmp [si], "o"
        jne victoria6o
        cmp [di], "o"
        jne victoria6o
        je v5Fila3o
        
        v5Fila3o:
            
            mov si, 0
            mov si, offset pfila3 
            
            add si, 4
            
            cmp [si], "o"
            jne victoria6o
            je jvictoriaO
    
    victoria6o:  ;victoria tercera columna
        
        mov si, 0
        mov di, 0
        
        mov si, offset pfila1
        mov di, offset pfila2
        
        add si, 8
        add di, 8
        
        cmp [si], "o"
        jne victoria7o
        cmp [di], "o"
        jne victoria7o
        je v6Fila3o
        
        v6Fila3o:
            
            mov si, 0
            mov si, offset pfila3 
            
            add si, 8
            
            cmp [si], "o"
            jne victoria7o
            je jvictoriaO
    
    victoria7o:   ;victoria de la diagonal creciente
        
        mov si, 0
        mov di, 0
        
        mov si, offset pfila1
        mov di, offset pfila2
        
        add di, 4
        
        cmp [si], "o"
        jne victoria8o
        cmp [di], "o"
        jne victoria8o
        je v7Fila3o
        
        v7Fila3o:
            
            mov si, 0
            mov si, offset pfila3 
            
            add si, 8
            
            cmp [si], "o"
            jne victoria8o
            je jvictoriaO
    
    victoria8o:  ;victoria de la diagonal decreciente
        
        mov si, 0
        mov di, 0
        
        mov si, offset pfila1
        mov di, offset pfila2
        
        add si, 8
        add di, 4
        
        cmp [si], "o"
        jne salirVO
        cmp [di], "o"
        jne salirVO
        je v8Fila3o
        
        v8Fila3o:
            
            mov si, 0
            mov si, offset pfila3
            
            cmp [si], "o"
            jne salirVO
            je jvictoriaO
        
    jvictoriaO: ;En caso de ganar imprime mensaje de victoria
        
        mov ax, 3
        int 10h
        
        inc vicO
        
        mov dx, 0 
        mov ax, 0
        lea dx, msgVO
                
        mov ah, 09h
        int 21h                   
    
    salirVO:
        
        pop ax
        pop dx                   
                                     
endm    


cmp X, 1
je GATOprimX

cmp O, 1
je GATOprimO

call printTablaInicial

GATOprimO: ;Juego donde parte el Jugador o

    miJugada fila1, fila2, fila3
    
    victoriaO contador, fila1, fila2, fila3
    
    mov ax, 0
    mov al, vicO
    cmp al, 1
    je end
    
    randomPosX fila1, fila2, fila3
    
    victoriaX contador, fila1, fila2, fila3
    mov al, vicX
    cmp al, 1
    je end
    jne GATOprimO

GATOprimX:  ;Juego donde parte el Jugador x

    randomPosX fila1, fila2, fila3
    
    victoriaX contador, fila1, fila2, fila3
    mov al, vicX
    cmp al, 1
    je end
    
    miJugada fila1, fila2, fila3
    
    victoriaO contador, fila1, fila2, fila3
    
    mov ax, 0
    mov al, vicO
    cmp al, 1
    je end
    jne GATOprimX    
        


printTablaInicial proc
    
    mov ax, 3
    int 10h
        
    mov si, offset fila1
    mov cx, 9
    
    pfila1:
            
     mov dx, [si]
     sub dx, 48
     mov dh, 0 
     
     add dx, 30h
    
     mov ah, 2h
     int 21h
    
     add si, 1
    loop pfila1 
    
    mov dx,13
    mov ah,2
    int 21h  
    mov dx,10
    mov ah,2
    int 21h
    
    mov si, offset fila2
    
    mov cx, 9
    
    pfila2:
            
     mov dx, [si]
     sub dx, 48
     mov dh, 0 
     
     add dx, 30h
    
     mov ah, 2h
     int 21h
    
     add si, 1
    loop pfila2
    
    mov dx,13
    mov ah,2
    int 21h  
    mov dx,10
    mov ah,2
    int 21h
    
    mov si, offset fila3
    mov cx, 9
    
    pfila3:
            
     mov dx, [si]
     sub dx, 48
     mov dh, 0 
     
     add dx, 30h
    
     mov ah, 2h
     int 21h
    
     add si, 1
     cmp cx,0
     je salir
    loop pfila3 
    
    salir:
    mov ax, 0
    mov dx, 0
    mov si, 0
    
endp


ret
end:
   
   mov ax, 4c00h
   int 21h
