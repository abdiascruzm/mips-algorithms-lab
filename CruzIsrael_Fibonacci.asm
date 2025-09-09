
# Programa: CruzIsrael_Fibonacci.asm
# Objetivo: Generar la serie de Fibonacci con N términos
#           y calcular la suma total de todos los términos
# Autor: Cruz Israel
# Arquitectura: MIPS32
# Ejemplo: Si N=5 → 0, 1, 1, 2, 3 (suma = 7)

.data
    # Mensajes del programa
    msg_cuantos: .asciiz "¿Cuántos números de la serie Fibonacci desea generar? "
    msg_error:   .asciiz "Error: debe ingresar un número positivo.\n"
    msg_serie:   .asciiz "La serie Fibonacci es: "
    msg_suma:    .asciiz "\nLa suma de todos los términos es: "
    coma_esp:    .asciiz ", "
    nueva_linea: .asciiz "\n"

.text
.globl main

main:

    # Pedir cantidad de términos

pedir_cantidad:
    li $v0, 4              # syscall print_string
    la $a0, msg_cuantos
    syscall
    
    li $v0, 5              # syscall read_int
    syscall
    move $t0, $v0          # $t0 = cantidad de términos solicitados
    
    # Validar que sea positivo
    blez $t0, error        # si $t0 <= 0, ir a error
    

    # Inicializar variables Fibonacci

    li $t1, 0              # $t1 = F(n-1) = primer término (0)
    li $t2, 1              # $t2 = F(n) = segundo término (1)
    li $t3, 0              # $t3 = contador de términos generados
    li $t4, 0              # $t4 = acumulador de suma total
    
    # Mostrar mensaje de inicio de serie
    li $v0, 4
    la $a0, msg_serie
    syscall
    
    # Caso especial: si solo quieren 1 término
    beq $t0, 1, solo_uno
    

    # Ciclo principal de Fibonacci

fibonacci_loop:
    # ¿Ya generamos todos los términos?
    beq $t3, $t0, mostrar_suma
    
    # Imprimir término actual ($t1)
    li $v0, 1              # print_int
    move $a0, $t1
    syscall
    
    # Sumar al acumulador
    add $t4, $t4, $t1      # suma_total += término_actual
    
    # Incrementar contador
    addi $t3, $t3, 1
    
    # Si no es el último, imprimir ", "
    beq $t3, $t0, sin_coma
    li $v0, 4
    la $a0, coma_esp
    syscall
    
sin_coma:
    # Calcular siguiente término de Fibonacci
    # Fórmula: F(n+1) = F(n) + F(n-1)
    add $t5, $t1, $t2      # $t5 = $t1 + $t2 (siguiente término)
    move $t1, $t2          # $t1 = $t2 (actualizar F(n-1))
    move $t2, $t5          # $t2 = $t5 (actualizar F(n))
    
    # Continuar ciclo
    j fibonacci_loop


    # Caso especial: solo 1 término
  
solo_uno:
    li $v0, 1
    li $a0, 0              # imprimir 0 (primer término)
    syscall
    li $t4, 0              # suma = 0
    j mostrar_suma


    # Mostrar suma total

mostrar_suma:
    li $v0, 4
    la $a0, msg_suma
    syscall
    
    li $v0, 1              # imprimir suma total
    move $a0, $t4
    syscall
    
    li $v0, 4
    la $a0, nueva_linea
    syscall
    
    # Terminar programa
    li $v0, 10
    syscall

   
    # Manejo de errores
  
error:
    li $v0, 4
    la $a0, msg_error
    syscall
    j pedir_cantidad       # volver a pedir cantidad

