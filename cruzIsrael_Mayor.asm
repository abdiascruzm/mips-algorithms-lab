
# Programa: CruzIsrael_Mayor.asm
# Objetivo: Encontrar el número mayor entre 3 y 5 números
#           ingresados por el usuario
# Autor: Cruz Israel
# Arquitectura: MIPS32


.data
    # Sección de datos - aquí definimos strings y variables
    msg_cuantos: .asciiz "¿Cuántos números desea comparar (mínimo 3, máximo 5)? "
    msg_error:   .asciiz "Error: debe ser un valor entre 3 y 5.\n"
    msg_ingrese: .asciiz "Ingrese el número #"
    msg_dos_p:   .asciiz ": "
    msg_mayor:   .asciiz "\nEl número mayor es: "
    nueva_linea: .asciiz "\n"

.text
    # Sección de código ejecutable
.globl main

main:

    # Pedir cantidad de números
 
pedir_cantidad:
    # Imprimir mensaje para pedir cantidad
    li $v0, 4              # syscall 4 = print_string
    la $a0, msg_cuantos    # cargar dirección del string en $a0
    syscall                # ejecutar llamada al sistema
    
    # Leer entero del usuario
    li $v0, 5              # syscall 5 = read_int
    syscall                # el resultado queda en $v0
    move $t0, $v0          # $t0 = cantidad de números a comparar
    
    # Validar rango (3 <= cantidad <= 5)
    slti $t1, $t0, 3       # $t1 = 1 si $t0 < 3, sino 0
    bne $t1, $zero, error  # si $t1 != 0, ir a error
    
    slti $t1, $t0, 6       # $t1 = 1 si $t0 < 6, sino 0  
    beq $t1, $zero, error  # si $t1 == 0 (o sea $t0 >= 6), ir a error
    

    # Inicializar variables del ciclo

    li $t2, 1              # $t2 = contador (empezamos en 1 para mostrar "número #1")
    li $t3, 0              # $t3 = número mayor actual (se inicializa con el primero)
    li $t4, 1              # $t4 = bandera para saber si es el primer número

leer_numeros:
    # Mostrar "Ingrese el número #X:"
    li $v0, 4              # print_string
    la $a0, msg_ingrese
    syscall
    
    li $v0, 1              # print_int
    move $a0, $t2          # imprimir el número del contador
    syscall
    
    li $v0, 4              # print_string  
    la $a0, msg_dos_p      # imprimir ": "
    syscall
    
    # Leer el número
    li $v0, 5              # read_int
    syscall
    move $t5, $v0          # $t5 = número ingresado
    
    # Si es el primer número, inicializar mayor
    beq $t4, 1, primer_numero
    
    # Comparar con el mayor actual
    slt $t6, $t5, $t3      # $t6 = 1 si $t5 < $t3, sino 0
    bne $t6, $zero, no_actualizar  # si $t5 < $t3, no actualizar
    move $t3, $t5          # actualizar mayor: $t3 = $t5
    
no_actualizar:
    addi $t2, $t2, 1       # incrementar contador
    ble $t2, $t0, leer_numeros    # si contador <= cantidad, continuar leyendo
    j mostrar_resultado    # si ya leímos todos, mostrar resultado
    
primer_numero:
    move $t3, $t5          # inicializar mayor con el primer número
    li $t4, 0              # cambiar bandera
    addi $t2, $t2, 1       # incrementar contador
    ble $t2, $t0, leer_numeros    # continuar si no hemos leído todos
    

    # Mostrar resultado

mostrar_resultado:
    li $v0, 4              # print_string
    la $a0, msg_mayor
    syscall
    
    li $v0, 1              # print_int
    move $a0, $t3          # imprimir el número mayor
    syscall
    
    li $v0, 4              # print_string
    la $a0, nueva_linea
    syscall
    
    # Terminar programa
    li $v0, 10             # syscall 10 = exit
    syscall


    # Manejo de errores

error:
    li $v0, 4              # print_string
    la $a0, msg_error
    syscall
    j pedir_cantidad       # volver a pedir la cantidad
