;Dibujo (50x30 chars)
org 100h
;EL DIBUJO ES DE 50X30 ,
;POR LO EJECUTAMOS 2 VECES EL SINGLE STEP  
;AGRANDAMOS LA PANTALLA A 50X30 Y LE DAMOS RUN

;Macro
CUADRO MACRO XI,YI,XF,YF,COLOR 
MOV AX, 0600H ;
MOV BH, COLOR ; COLOR DE FONDO Y LETRA

MOV CH, YI ; Y INICIO
MOV CL, XI ; X INICIO
MOV DH, YF ; Y FIN
MOV DL, XF ; X FIN
INT 10H
ENDM

INT 10h

cuadro 0,0,55,38,01000001B ;Fondo de pantalla.

;Piel1
cuadro 19,6,38,27,01110001B

;Piel2
cuadro 22,30,36,30,01110001B                                        
cuadro 21,29,37,29,01110001B 
cuadro 20,28,38,28,01110001B

;Trofeo
cuadro 3,3,12,3,6
cuadro 3,3,3,9,6
cuadro 3,9,4,9,6
cuadro 4,9,4,10,6
cuadro 5,10,5,11,6
cuadro 6,11,6,11,6
cuadro 7,12,7,16,6
cuadro 6,16,6,16,6
cuadro 5,17,5,18,6
cuadro 5,18,11,18,6
cuadro 11,17,11,18,6
cuadro 9,16,10,16,6
cuadro 9,12,9,16,6
cuadro 10,11,11,11,6
cuadro 11,10,12,10,6
cuadro 12,9,12,9,6
cuadro 13,3,13,9,6
;Agarre
cuadro 0,5,2,5,6
cuadro 0,5,0,8,6
cuadro 0,8,1,8,6
cuadro 1,9,2,9,6
;Agarre2
cuadro 13,5,15,5,6
cuadro 15,5,15,8,6
cuadro 14,8,15,8,6
cuadro 13,9,14,9,6

;Color del trofeo
cuadro 4,4,12,8,11100001B
cuadro 4,9,11,9,11100001B
cuadro 5,10,10,10,11100001B
cuadro 7,11,9,11,11100001B
cuadro 8,11,8,17,11100001B
cuadro 6,17,10,17,11100001B
;Detalles
cuadro 5,5,5,7,11110001B
cuadro 8,6,8,9,01100001B
cuadro 7,7,7,7,01100001B 

;Pielfalta
cuadro 39,7,39,19,01110001B
cuadro 40,10,40,19,01110001B
cuadro 42,14,43,15,01110001B
cuadro 41,12,41,16,01110001B
cuadro 18,14,18,14,01110001B 

;Pelo(Parte derecha)
cuadro 42,9,42,13,6
cuadro 40,9,41,11,6
cuadro 39,8,41,8,6
cuadro 38,7,41,7,6
cuadro 18,6,41,6,6
cuadro 18,6,18,13,6 
cuadro 17,7,17,12,6
cuadro 19,5,19,10,6
cuadro 20,4,20,7,6
cuadro 21,4,38,5,6
cuadro 22,3,37,3,6
cuadro 25,2,34,2,6


;Barba
cuadro 25,25,35,25,6
cuadro 24,24,36,24,6
cuadro 23,23,37,23,6
cuadro 29,20,32,20,6
;Barba(Parte derecha)
cuadro 36,22,38,22,6
cuadro 36,19,39,21,6
cuadro 41,17,41,19,6
cuadro 42,16,42,18,6
cuadro 40,19,40,19,6

;Camisa
cuadro 7,30,21,35,10110001B
cuadro 8,29,20,29,10110001B
cuadro 12,28,19,28,10110001B
cuadro 18,27,18,27,10110001B

;Linea(Contorno)
cuadro 6,29,6,35,6
cuadro 7,29,8,29,6
cuadro 7,28,12,28,6
cuadro 11,27,18,27,6
cuadro 18,26,19,26,6
cuadro 19,27,19,27,6
cuadro 20,27,20,17,6
cuadro 20,28,20,28,6
cuadro 21,28,21,29,6
cuadro 22,29,37,29,6
cuadro 37,28,37,29,6
cuadro 38,27,38,28,6
cuadro 18,26,18,26,6

;Camisa(Color)
cuadro 8,29,8,35,11110001B
cuadro 10,29,10,35,11110001B
cuadro 12,28,12,35,11110001B
cuadro 14,28,14,35,11110001B
cuadro 16,28,16,35,11110001B
cuadro 18,27,18,35,11110001B
cuadro 20,29,20,35,11110001B

;Camisa(Parte derecha)
cuadro 37,30,51,35,10110001B
cuadro 38,29,44,29,10110001B 
cuadro 39,28,40,28,11110001B

;Color(Parte derecha)
cuadro 50,30,50,36,11110001B
cuadro 48,30,48,36,11110001B
cuadro 46,30,46,36,11110001B
cuadro 44,29,44,36,11110001B
cuadro 42,29,42,36,11110001B
cuadro 40,29,40,36,11110001B
cuadro 38,29,38,36,11110001B
cuadro 39,28,39,28,10110001B

;Linea(Contorno derecha)
cuadro 52,30,52,35,6
cuadro 45,30,52,30,6
cuadro 45,28,45,29,6
cuadro 41,28,45,28,6
cuadro 39,27,41,27,6

;Camisa fi
cuadro 22,31,36,35,11110001B
              
;Barba(Parte izquierda)
cuadro 22,21,25,22,6
cuadro 21,20,24,20,6
cuadro 20,19,24,19,6
cuadro 18,17,20,17,6
cuadro 18,16,19,16,6
cuadro 18,15,18,15,6
cuadro 19,18,20,18,6
;Cerrar barba
cuadro 24,18,36,18,6
cuadro 25,17,35,17,6
cuadro 29,18,31,18,01100001B

;Nariz
cuadro 27,15,33,15,6
;Orejasiz 

cuadro 17,13,17,16,01110001B
cuadro 15,12,16,15,01110001B

;Orejasderecha
cuadro 43,13,44,16,01110001B

;Peloderecha
cuadro 42,9,42,13,6
cuadro 40,9,41,11,6
cuadro 39,8,41,8,6
cuadro 38,7,41,7,6
cuadro 18,6,41,6,6
cuadro 18,6,18,13,6 
cuadro 17,7,17,12,6
cuadro 19,5,19,10,6
cuadro 20,4,20,7,6
cuadro 21,4,38,5,6
cuadro 22,3,37,3,6
cuadro 25,2,34,2,6

;Pelo
cuadro 39,5,40,5,6
cuadro 39,4,39,4,6
 
;Ojo1
cuadro 24,10,28,12,6
cuadro 23,11,23,11,6

;Color de ojo1
cuadro 24,11,26,11,01100001B
 
;Ojo2
cuadro 33,10,36,12,6
cuadro 37,11,37,12,6
cuadro 32,11,32,11,6

;Color de ojo2
cuadro 33,11,36,11,01100001B


















































