# SUB con positivos/negativos; SLT/SLTI.
.data
dec_potencias: .word 1000000000, 100000000, 10000000, 1000000, 100000, 10000, 1000, 100, 10, 1, 0
m1: .asciiz "10-3 = "
m2: .asciiz "3-10 = "
m3: .asciiz "-1-1 = "
m4: .asciiz "3<10 = "
m5: .asciiz "10<3 = "
m6: .asciiz "-1<1 = "
m7: .asciiz "1<-1 = "
m8: .asciiz "-1<0 = "

.text
main:
    # SUB con operandos positivos: 10 - 3 = 7
    addi $s0, $zero, 10
    addi $s1, $zero, 3
    sub  $t0, $s0, $s1
    add  $t6, $t0, $zero
    la   $a0, m1
    jal  imprimir_str
    add  $a0, $t6, $zero
    jal  imprimir_dec         # 7
    jal  nueva_linea

    # SUB con operando negativo: 3 - 10 = -7
    sub  $t1, $s1, $s0
    add  $t6, $t1, $zero
    la   $a0, m2
    jal  imprimir_str
    add  $a0, $t6, $zero
    jal  imprimir_dec         # -7
    jal  nueva_linea

    # SUB con dos negativos: -1 - 1 = -2
    addi $s2, $zero, -1
    addi $s3, $zero, 1
    sub  $t2, $s2, $s3
    la   $a0, m3
    jal  imprimir_str
    add  $a0, $t2, $zero
    jal  imprimir_dec         # -2
    jal  nueva_linea

    # SLT con positivos: 3 < 10 -> 1; 10 < 3 -> 0
    slt  $t0, $s1, $s0
    add  $t6, $t0, $zero
    la   $a0, m4
    jal  imprimir_str
    add  $a0, $t6, $zero
    jal  imprimir_dec         # 1
    jal  nueva_linea

    slt  $t1, $s0, $s1
    add  $t6, $t1, $zero
    la   $a0, m5
    jal  imprimir_str
    add  $a0, $t6, $zero
    jal  imprimir_dec         # 0
    jal  nueva_linea

    # SLT con negativo: -1 < 1 -> 1
    slt  $t2, $s2, $s3
    la   $a0, m6
    jal  imprimir_str
    add  $a0, $t2, $zero
    jal  imprimir_dec         # 1
    jal  nueva_linea

    # SLT con negativo: 1 < -1 -> 0
    slt  $t3, $s3, $s2
    la   $a0, m7
    jal  imprimir_str
    add  $a0, $t3, $zero
    jal  imprimir_dec         # 0
    jal  nueva_linea

    # SLTI: -1 < 0 -> 1
    slti $t4, $s2, 0
    la   $a0, m8
    jal  imprimir_str
    add  $a0, $t4, $zero
    jal  imprimir_dec         # 1
    jal  nueva_linea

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
