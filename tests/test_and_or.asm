# AND/OR R-type con operandos con bits altos a 1.
.data
dec_potencias: .word 1000000000, 100000000, 10000000, 1000000, 100000, 10000, 1000, 100, 10, 1, 0
m_a1: .asciiz "and1 = "
m_o1: .asciiz "or1  = "
m_a2: .asciiz "and2 = "
m_o2: .asciiz "or2  = "

.text
main:
    # 0x8000ffff y 0xffff8000: ambos tienen unos en los bits 31:16
    lui  $s0, 0x8000
    ori  $s0, $s0, 0xffff
    lui  $s1, 0xffff
    ori  $s1, $s1, 0x8000
    and  $t0, $s0, $s1        # 0x80008000
    add  $t6, $t0, $zero
    la   $a0, m_a1
    jal  imprimir_str
    add  $a0, $t6, $zero
    jal  imprimir_dec
    jal  nueva_linea
    or   $t0, $s0, $s1        # 0xffffffff
    add  $t6, $t0, $zero
    la   $a0, m_o1
    jal  imprimir_str
    add  $a0, $t6, $zero
    jal  imprimir_dec
    jal  nueva_linea

    # 0x80011234 y 0x8f0ff0f0: otro par con bits altos a 1
    lui  $s2, 0x8001
    ori  $s2, $s2, 0x1234
    lui  $s3, 0x8f0f
    ori  $s3, $s3, 0xf0f0
    and  $t0, $s2, $s3        # 0x80011030
    add  $t6, $t0, $zero
    la   $a0, m_a2
    jal  imprimir_str
    add  $a0, $t6, $zero
    jal  imprimir_dec
    jal  nueva_linea
    or   $t0, $s2, $s3        # 0x8f0ff2f4
    add  $t6, $t0, $zero
    la   $a0, m_o2
    jal  imprimir_str
    add  $a0, $t6, $zero
    jal  imprimir_dec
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
