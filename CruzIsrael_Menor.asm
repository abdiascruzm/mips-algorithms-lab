
# Programa: CruzIsrael_Menor.asm
# Objetivo: Encontrar el número menor entre 3 y 5 números
#           ingresados por el usuario
# Autor: Cruz Israel
# Arquitectura: MIPS32


.data
    # Definición de strings y datos
    msg_cuantos: .asciiz "¿Cuántos números desea comparar (mínimo 3, máximo 5)? "
    msg_error:   .asciiz "Error: debe ser un valor entre 3 y 5.\n"
    msg_ingrese: .asciiz "Ingrese el número #"
    msg_dos_p:   .asciiz ": "
    msg_menor:   .asciiz "\nEl número menor es: "
    nueva_linea: .asciiz "\n"

.text
.globl main

main:

    # Pedir y validar cantidad

pedir_cantidad:
    # Mostrar mensaje
    li $v0, 4              # syscall para imprimir string
    la $a0, msg_cuantos    # cargar dirección del mensaje
    syscall
    
    # Leer cantidad del usuario
    li $v0, 5              # syscall para leer entero
    syscall
    move $t0, $v0          # $t0 = cantidad de números
    
    # Validar que esté entre 3 y 5
    slti $t1, $t0, 3       # $t1 = ($t0 < 3) ? 1 : 0
    bne $t1, $zero, error  # si $t0 < 3, ir a error
    
    slti $t1, $t0, 6       # $t1 = ($t0 < 6) ? 1 : 0
    beq $t1, $zero, error  # si $t0 >= 6, ir a error
    

    # Inicializar variables

    li $t2, 1              # $t2 = contador de números (1, 2, 3...)
    li $t3, 0              # $t3 = menor actual
    li $t4, 1              # $t4 = bandera primer número (1=verdadero, 0=falso)

leer_numeros:
    # Mostrar "Ingrese el número #X:"
    li $v0, 4
    la $a0, msg_ingrese
    syscall
    
    li $v0, 1              # imprimir número del contador
    move $a0, $t2
    syscall
    
    li $v0, 4
    la $a0, msg_dos_p      # imprimir ": "
    syscall
    
    # Leer número del usuario
    li $v0, 5
    syscall
    move $t5, $v0          # $t5 = número ingresado
    
    # ¿Es el primer número?
    beq $t4, 1, primer_numero
    
    # Comparar con menor actual
    slt $t6, $t5, $t3      # $t6 = ($t5 < $t3) ? 1 : 0
    beq $t6, $zero, no_actualizar  # si $t5 >= $t3, no actualizar
    move $t3, $t5          # actualizar menor: $t3 = $t5
    
no_actualizar:
    addi $t2, $t2, 1       # incrementar contador
    ble $t2, $t0, leer_numeros    # si contador <= cantidad, continuar
    j mostrar_resultado
    
primer_numero:
    move $t3, $t5          # inicializar menor = primer número
    li $t4, 0              # cambiar bandera (ya no es el primero)
    addi $t2, $t2, 1       # incrementar contador
    ble $t2, $t0, leer_numeros    # continuar ciclo
    

    # Mostrar resultado

mostrar_resultado:
    li $v0, 4
    la $a0, msg_menor
    syscall
    
    li $v0, 1              # imprimir el número menor
    move $a0, $t3
    syscall
    
    li $v0, 4
    la $a0, nueva_linea
    syscall
    
    # Salir del programa
    li $v0, 10
    syscall


    # Manejo de errores

error:
    li $v0, 4
    la $a0, msg_error
    syscall
    j pedir_cantidad       # volver a pedir cantidad
