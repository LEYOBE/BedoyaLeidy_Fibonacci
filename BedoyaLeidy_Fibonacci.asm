################################################################################
# Ejercicio 3: Generar N números de la serie Fibonacci y sumarlos.
################################################################################

.data
    # --- Cadenas de texto para la interfaz de usuario ---
    prompt_n:   .asciiz "Cuantos numeros de la serie Fibonacci desea generar: "
    serie_msg:  .asciiz "La serie Fibonacci es: "
    suma_msg:   .asciiz "\nLa suma total de la serie es: "
    separator:  .asciiz ", "

.text
.globl main

main:
    # --------------------------------------------------------------------------
    # 1. Solicitar y leer el número de elementos (N)
    # --------------------------------------------------------------------------
    li $v0, 4
    la $a0, prompt_n
    syscall

    li $v0, 5
    syscall
    move $t0, $v0               # $t0 = N (cantidad de elementos a generar)

    # --------------------------------------------------------------------------
    # 2. Manejo de casos base (N=0, N=1, N=2) e inicialización
    # --------------------------------------------------------------------------
    li $v0, 4
    la $a0, serie_msg
    syscall

    # Si N <= 0, no se imprime nada y se va al final.
    blez $t0, fin_programa

    # --- Imprimir el primer término (0) ---
    li $v0, 1
    li $a0, 0
    syscall
    
    # Inicializar la suma y los primeros valores de la serie.
    li $s2, 0                   # suma = 0
    li $s0, 0                   # a = 0 (primer término)
    li $s1, 1                   # b = 1 (segundo término)

    # Si N es 1, ya terminamos. Saltamos a imprimir la suma.
    beq $t0, 1, imprimir_suma

    # --- Imprimir el segundo término (1) ---
    li $v0, 4
    la $a0, separator
    syscall
    li $v0, 1
    li $a0, 1
    syscall
    
    # Actualizar la suma (0 + 1 = 1)
    li $s2, 1

    # Si N es 2, ya terminamos. Saltamos a imprimir la suma.
    beq $t0, 2, imprimir_suma

    # --------------------------------------------------------------------------
    # 3. Bucle para generar el resto de la serie (desde el 3er término)
    # --------------------------------------------------------------------------
    li $t1, 2                   # Inicializa el contador del bucle i = 2 (porque ya generamos 2 términos).

loop_fibonacci:
    # --- Condición de salida del bucle ---
    # Si el contador ($t1) es igual a N ($t0), el bucle termina.
    beq $t1, $t0, imprimir_suma

    # --- Calcular el siguiente término ---
    add $t3, $s0, $s1           # siguiente_termino = a + b

    # --- Imprimir el término ---
    li $v0, 4
    la $a0, separator
    syscall
    li $v0, 1
    move $a0, $t3
    syscall

    # --- Actualizar la suma ---
    add $s2, $s2, $t3           # suma = suma + siguiente_termino

    # --- Actualizar los valores para la siguiente iteración ---
    move $s0, $s1               # El nuevo 'a' es el antiguo 'b'.
    move $s1, $t3               # El nuevo 'b' es el término que acabamos de calcular.

    # --- Incrementar contador y repetir ---
    addi $t1, $t1, 1            # i = i + 1
    j loop_fibonacci

imprimir_suma:
    # --------------------------------------------------------------------------
    # 4. Mostrar el resultado de la suma total
    # --------------------------------------------------------------------------
    li $v0, 4
    la $a0, suma_msg
    syscall

    li $v0, 1
    move $a0, $s2               # Mueve la suma ($s2) para ser impresa.
    syscall

fin_programa:
    # --------------------------------------------------------------------------
    # 5. Finalizar el programa
    # --------------------------------------------------------------------------
    li $v0, 10
    syscall