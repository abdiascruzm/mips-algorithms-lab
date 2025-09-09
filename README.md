# Laboratorio MIPS Assembly - Procesador Escalar Segmentado

## Información del Proyecto

**Asignatura:** Arquitectura de Computadores  
**Laboratorio:** Simulación y optimización de un programa en procesador escalar segmentado  
**Autor:** Cruz Israel  
**Plataforma:** Arch Linux  
**Simulador:** MARS (MIPS Assembler and Runtime Simulator)  

## Objetivos

- Simular y optimizar programas en un procesador escalar segmentado usando MARS
- Desarrollar scripts en Assembly MIPS que manejen entrada y salida por consola
- Implementar algoritmos de comparación para encontrar números mayor y menor
- Generar y calcular la serie Fibonacci con suma de términos
- Documentar y comentar código Assembly de manera clara y precisa

## Estructura del Proyecto

```
mips-lab/
├── CruzIsrael_Mayor.asm      # Encuentra el número mayor entre 3-5 números
├── CruzIsrael_Menor.asm      # Encuentra el número menor entre 3-5 números
├── CruzIsrael_Fibonacci.asm  # Genera serie Fibonacci y calcula suma
└── README.md                 # Este archivo
```

## Instalación

### Arch Linux
```bash
yay -S mars-mips
mars
```

### Otras distribuciones
Descargar JAR oficial desde [Missouri State](https://computerscience.missouristate.edu/mars-mips-simulator.htm) o [GitHub Releases](https://github.com/dpetersanderson/MARS/releases)

**Requisitos:** Java Runtime Environment (JRE)

```bash
java -jar Mars4_5.jar
```

### Por distribución

**Fedora:**
```bash
sudo dnf install mars
```

**macOS (MacPorts):**
```bash
sudo port install mars
```

## Programas

### 1. Número Mayor (CruzIsrael_Mayor.asm)
Solicita cantidad de números (3-5), los lee y muestra el mayor.

**Ejemplo:**
```
¿Cuántos números desea comparar (mínimo 3, máximo 5)? 4
Ingrese el número #1: 15
Ingrese el número #2: 8
Ingrese el número #3: 23
Ingrese el número #4: 12

El número mayor es: 23
```

### 2. Número Menor (CruzIsrael_Menor.asm)
Funcionalidad similar pero encuentra el menor.

**Ejemplo:**
```
¿Cuántos números desea comparar (mínimo 3, máximo 5)? 3
Ingrese el número #1: 45
Ingrese el número #2: 12
Ingrese el número #3: 67

El número menor es: 12
```

### 3. Serie Fibonacci (CruzIsrael_Fibonacci.asm)
Genera N términos de Fibonacci y calcula su suma.

**Ejemplo:**
```
¿Cuántos números de la serie Fibonacci desea generar? 6
La serie Fibonacci es: 0, 1, 1, 2, 3, 5
La suma de todos los términos es: 12
```

## Uso

### En MARS:
1. Abrir archivo: File → Open → seleccionar_archivo.asm
2. Compilar: Run → Assemble (F3)
3. Ejecutar: Run → Go (F5)

## Conceptos Implementados

### Registros MIPS
- `$v0`: Códigos de syscall
- `$a0`: Argumentos para syscalls
- `$t0-$t6`: Registros temporales
- `$zero`: Registro siempre en cero

### Syscalls
- `li $v0, 1`: Imprimir entero
- `li $v0, 4`: Imprimir string
- `li $v0, 5`: Leer entero
- `li $v0, 10`: Terminar programa

### Instrucciones de control
- `beq`, `bne`: Saltos condicionales por igualdad
- `blt`, `ble`: Saltos por comparación
- `j`: Salto incondicional
- `slt`, `slti`: Set on less than

## Casos de Prueba

### Mayor/Menor
- Entrada válida (3-5 números)
- Validación de rango
- Números negativos
- Números repetidos

### Fibonacci
- N = 1 → Serie: 0, Suma: 0
- N = 5 → Serie: 0,1,1,2,3, Suma: 7
- N = 10 → Serie completa

## Recursos

- [MIPS Assembly Language Programming](https://chortle.ccsu.edu/AssemblyTutorial/index.html)

---

Proyecto académico desarrollado en Arch Linux usando MARS MIPS Simulator
