# LB/LBU: extension de signo frente a cero.
.data
buf: .space 4
dec_potencias: .word 1000000000, 100000000, 10000000, 1000000, 100000, 10000, 1000, 100, 10, 1, 0
m_lw:  .asciiz "lw = "
m_b0:  .asciiz "b0 lb="
m_u0:  .asciiz " lbu="
m_b1:  .asciiz "b1 lb="
m_u1:  .asciiz " lbu="
m_b2:  .asciiz "b2 lb="
m_u2:  .asciiz " lbu="
m_b3:  .asciiz "b3 lb="

.text
main:
    la   $s0, buf
    addi $t0, $zero, 0x80
    sb   $t0, 0($s0)
    addi $t0, $zero, 0x7f
    sb   $t0, 1($s0)
    addi $t0, $zero, -1
    sb   $t0, 2($s0)
    addi $t0, $zero, 1
    sb   $t0, 3($s0)

    la   $a0, m_lw
    jal  imprimir_str
    lw   $a0, 0($s0)
    jal  imprimir_dec         # esperado: 33554304
    jal  nueva_linea

    la   $a0, m_b0
    jal  imprimir_str
    lb   $a0, 0($s0)
    jal  imprimir_dec         # -128
    la   $a0, m_u0
    jal  imprimir_str
    lbu  $a0, 0($s0)
    jal  imprimir_dec         # 128
    jal  nueva_linea

    la   $a0, m_b1
    jal  imprimir_str
    lb   $a0, 1($s0)
    jal  imprimir_dec         # 127
    la   $a0, m_u1
    jal  imprimir_str
    lbu  $a0, 1($s0)
    jal  imprimir_dec         # 127
    jal  nueva_linea

    la   $a0, m_b2
    jal  imprimir_str
    lb   $a0, 2($s0)
    jal  imprimir_dec         # -1
    la   $a0, m_u2
    jal  imprimir_str
    lbu  $a0, 2($s0)
    jal  imprimir_dec         # 255
    jal  nueva_linea

    la   $a0, m_b3
    jal  imprimir_str
    lb   $a0, 3($s0)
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
