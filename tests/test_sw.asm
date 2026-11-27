# Diagnostico SW/LW: palabras completas y direcciones alineadas.
.data
buf: .space 12
dec_potencias: .word 1000000000, 100000000, 10000000, 1000000, 100000, 10000, 1000, 100, 10, 1, 0
m1: .asciiz "lw[0] = "
m2: .asciiz "lw[4] = "
m3: .asciiz "lw[8] = "

.text
main:
    la   $s0, buf
    lui  $t0, 0x8070
    ori  $t0, $t0, 0xf00d
    sw   $t0, 0($s0)
    lui  $t1, 0x1234
    ori  $t1, $t1, 0x5678
    sw   $t1, 4($s0)
    addi $t2, $zero, -1
    sw   $t2, 8($s0)

    la   $a0, m1
    jal  imprimir_str
    lw   $a0, 0($s0)
    jal  imprimir_dec         # -2140213235
    jal  nueva_linea
    la   $a0, m2
    jal  imprimir_str
    lw   $a0, 4($s0)
    jal  imprimir_dec         # 305419896
    jal  nueva_linea
    la   $a0, m3
    jal  imprimir_str
    lw   $a0, 8($s0)
    jal  imprimir_dec         # -1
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
