.data
dec_potencias: .word 1000000000, 100000000, 10000000, 1000000, 100000, 10000, 1000, 100, 10, 1, 0
msg_s1:    .asciiz "s1 = "
msg_and1:  .asciiz "s1 & 0xff0f = "
msg_and2:  .asciiz "s1 & 0x000f = "
msg_ori:   .asciiz "ori 0x8000 = "

.text
main:
    # Preparar $s1 = -7 = 0xfffffff9
    addi $s1, $zero, -7

    # PRUEBA 1: comprobar que $s1 tiene el valor correcto
    la   $a0, msg_s1
    jal  imprimir_str
    add  $a0, $s1, $zero
    jal  imprimir_dec
    jal  nueva_linea

    # PRUEBA 2: comprobar ANDI
    la   $a0, msg_and1
    jal  imprimir_str
    andi $a0, $s1, 0xff0f
    jal  imprimir_dec
    jal  nueva_linea

    # PRUEBA 3: comprobar otro ANDI
    la   $a0, msg_and2
    jal  imprimir_str
    andi $a0, $s1, 0x000f
    jal  imprimir_dec
    jal  nueva_linea

    # PRUEBA 4: comprobar ORI como control
    la   $a0, msg_ori
    jal  imprimir_str
    ori  $a0, $zero, 0x8000
    jal  imprimir_dec
    jal  nueva_linea

    # Terminar
    addi $v0, $zero, 10
    syscall


# --- Rutinas de salida ---
imprimir_str:
    add  $t0, $a0, $zero
is_loop:
    lb   $t1, 0($t0)
    beq  $t1, $zero, is_fin
    add  $a0, $t1, $zero
    addi $v0, $zero, 11
    syscall
    addi $t0, $t0, 1
    j    is_loop
is_fin:
    jr   $ra

imprimir_dec:
    add  $t0, $a0, $zero
    slt  $t1, $t0, $zero
    beq  $t1, $zero, dec_pos
    addi $a0, $zero, 45
    addi $v0, $zero, 11
    syscall
    sub  $t0, $zero, $t0
dec_pos:
    la   $t5, dec_potencias
    addi $t4, $zero, 0
dec_bucle:
    lw   $t1, 0($t5)
    beq  $t1, $zero, dec_cero
    addi $t2, $zero, 0
dec_resta:
    slt  $t3, $t0, $t1
    bne  $t3, $zero, dec_digito
    sub  $t0, $t0, $t1
    addi $t2, $t2, 1
    j    dec_resta
dec_digito:
    bne  $t4, $zero, dec_imprime
    beq  $t2, $zero, dec_salta
dec_imprime:
    addi $a0, $t2, 48
    addi $v0, $zero, 11
    syscall
    addi $t4, $zero, 1
dec_salta:
    addi $t5, $t5, 4
    j    dec_bucle
dec_cero:
    bne  $t4, $zero, dec_fin
    addi $a0, $zero, 48
    addi $v0, $zero, 11
    syscall
dec_fin:
    jr   $ra

nueva_linea:
    addi $a0, $zero, 10
    addi $v0, $zero, 11
    syscall
    jr   $ra