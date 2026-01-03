;Codigo hecho por Martin Ferrada Barahona

org 100h

.DATA

    
    arr db 5 DUP(?)  
    decimal1 db ?
    decimal2 dw ?
    decimal3 dw ?
      
    cont dw ?
    
    imparN db ?
    
    numeroPrimo db ?
    
    suma dw ?
    
    narcisoNum db ?
    
    salida db 0
    
    cualPrint dw 0 
    
    msg1 db 'El numero$'
    
    msgP db 'es primo$'
    
    msgN db 'es narciso$'
    
    msgI db 'es impar$'
    
    msgPN db 'es primo y narciso$'
    
    msgPI db 'es primo e impar$'
    
    msgNI db 'es narciso e impar$'
    
    msgT db 'cumple con los 3$' 
    
    msgNN db 'no cumple con ningun caso$'
    
    
    

.CODE
    
    mov ax, @data
    mov ds, ax 
    
    mov cx, 5
    mov si, offset arr
    
    
    loop1:
        
        mov ax, decimal2
        mov bx, 10 
        mul bx
        
        mov decimal3, ax
                              
        mov ah, 01h
        int 21h
        
        cmp al, 13
        je salir ;Si apretamos enter lo detecta como si hubiera terminado de escribir el numero
        
        mov dx, decimal3
        mov decimal2, dx
        
        sub al, 48;Aca convertimos el numero de ascii a decimal
        mov decimal1, al
        cmp cont, 4
        je sumaDif; Aca es en caso de que le numero tenga mas de 4 digitos
        jg sumaNor
        
        sumaDif:
            
            
            
            mov ah, 0 
            add decimal2, ax
            jmp sumar
        
        sumaNor:
            
            add decimal2, ax
        
        mov dx, decimal2
        cmp dx, decimal3
        je sumar
        
        sub decimal2, 256; restamos 256 par que la variable no sobrepase los 8bit
        jmp sg
        sumar:
            
            add dl, decimal1
            mov decimal2, dx
        sg:
                           
        mov [si], al
        inc cont
        inc si 
        
    loop loop1
    
    salir:
        mov ax, 0
        mov bx, 0
         
    
narciso macro var1, var2, var3, array
        
        local seguirN
        local mult
        local pregMult
        local numeroNarciso
        local salirN
        
        
        mov si, offset array
        mov ax, [si]
        mov bx, [si]
        mov ah, 0
        mov bh, 0
        
        
        mov cx, 0
        mov cx, var1
        dec cx
        cmp cx, 0
        je  unNumero ;Este caso es si el numero que fue dado es de solamente un digito
        jmp mult                      
        
        seguirN:
            
            mov ax, 0
            mov bx, 0

            inc di
            inc si
           
            mov ax, [si]
            mov bx, [si]
            mov ah, 0
            mov bh, 0
            mov cx, 0
            mov cx, var1 
            dec cx
            
        
        mult: ;Aqui de cierta manera elevamos el numero por la cantidad de digitos que tiene el numero completo
            
           mov dx, 0 
           mul bx
           
           mov dx, var2
           
           cmp ax, dx ;Aca preguntamos si es que la potencia del numero es mayor que el numero dado
           jg  salirN
             
        loop mult    
        
        unNumero: 
        
        add var3, ax ;Aca le sumamos la potencia a la variable suma
        mov ax, var3
        mov dx, var2
                     ;Luego comparamos si el numero dado es igual a la suma
        cmp ax, dx
        je numeroNarciso
        jg salirN
        jl pregMult
        
        pregMult:
            
            mov bx, 0
            
            mov bx, var1
                        
            cmp di, bx
            je  salirN
            jne seguirN    
        
        numeroNarciso:
            
            inc narcisoNum
            add cualPrint, 1
           
        salirN:
                   
        pop ax
        pop bx
        pop cx
        pop dx
        pop si
        pop di
endm

impar macro var1
    
     mov ax, var1
     mov bx, 2
     mov dx, 0
     div bx
     
     cmp dx, 0
     je salirP
     
     inc imparN
     add cualPrint, 10
     
     salirP:
     
     pop ax
     pop bx
     pop cx
     pop dx
      
    
endm

primos macro var1 
    
    mov ax, var1
    mov bx, 1
    mov dx, 0
    cmp ax, 2
    je parPrimo
    jg primo
    jl salirPr
    
    primo:
        
        mov ax, 0
        mov dx, 0
        mov ax, var1
        inc bx
        div bx
        
        cmp dx, 0
        je pregPrimo
        jg primo
              
              esPrimo:
                    
                    inc numeroPrimo
                    add cualPrint, 100
                    jmp salirPr
                    
    parPrimo: ;Caso aislado del unico numero primo par
        
        inc numeroPrimo
        add cualPrint, 100
        jmp salirPr
    
    pregPrimo:; preguntamos si el contador es igual al numero para saber si realmente es primo
          mov ax, var1
          cmp bx, ax
          je esPrimo
          
    salirPr:
    
        pop ax
        pop bx
                                 
    
endm 

print macro   
     
     mov ax, 0
     mov bx, 0
     mov dx, 0
     
     mov ax, 3
     int 10h  ; aqui limpiamos la pantalla
     
     lea dx, msg1
     
     mov ah, 09h
     int 21h 
     
     mov dl, ' '
     mov ah, 2
     int 21h
     
     mov dx, 0
     mov dx, cualPrint
     cmp dx, 0
     je ningunCaso
     
     mov dx, 0
     mov dx, cualPrint
     cmp dx, 111
     je es3 ; Este caso es si se cumplen los 3
     jne Arreglo
     
     Arreglo:
     
         mov ax, 0
         mov bx, 0
         mov cx, 0
         mov dx, 0
         mov si, 0
        
        
         mov si, offset arr
         mov bx, cont
         mov cx, bx
        
         ciclo: ;imprime el numero para poder decir que tipo de numero es
            
             mov dx, [si]
             mov dh, 0
             add dx, 30h
            
             mov ah, 2h
             int 21h
            
             add si, 1
         loop ciclo 
         
         mov dl, ' '
         mov ah, 2
         int 21h
         
         mov ax, 0
         mov ax, cualPrint
         cmp ax, 100
         je Pr
         
         mov ax, 0
         mov ax, cualPrint
         cmp ax, 10
         je Im
         
         mov ax, 0
         mov ax, cualPrint
         cmp ax, 1
         je Nar
         
         mov ax, 0
         mov ax, cualPrint
         cmp ax, 110
         je PrIm 
         
         mov ax, 0
         mov ax, cualPrint
         cmp ax, 101
         je PrNar
         
         mov ax, 0
         mov ax, cualPrint
         cmp ax, 11
         je NarIm
         
         NarIm: ;Caso narciso e impar
            
            mov dx, 0
            lea dx, msgNI
            
            mov ah, 09h
            int 21h
            jmp salidaPrint
         
         PrNar: ;Caso primo y narciso
            
            mov dx, 0
            lea dx, msgPN
            
            mov ah, 09h
            int 21h
            jmp salidaPrint
         
         PrIm: ;Caso primo e impar
            
            mov dx, 0
            lea dx, msgPI
            
            mov ah, 09h
            int 21h
            jmp salidaPrint
         
         Nar: ;Caso solamente narciso
            
            mov dx, 0
            lea dx, msgN
            
            mov ah, 09h
            int 21h
            jmp salidaPrint
         
         Im: ;Caso solamente impar
            
            mov dx, 0
            lea dx, msgI
            
            mov ah, 09h
            int 21h
            jmp salidaPrint
         
         Pr: ;Caso solamente primo
            
            mov dx, 0
            lea dx, msgP
            
            mov ah, 09h
            int 21h
            jmp salidaPrint 
         
         
     es3:
        
        mov dx, 0
        lea dx, msgT
        
        mov ah, 09h
        int 21h
        
     ningunCaso:
        
        mov dx, 0
        lea dx, msgNN
        
        mov ah, 09h
        int 21h        
    
    salidaPrint:
          
        pop ax
        pop bx
        pop cx
        pop dx  
                
endm
     
    narciso cont, decimal2, suma, arr 
    
    impar decimal2
    
    primos decimal2

    print 
                      
ret




