# BEQ/BNE tomada y no tomada, bucle hacia atras.
.data
dec_potencias: .word 1000000000, 100000000, 10000000, 1000000, 100000, 10000, 1000, 100, 10, 1, 0
m1: .asciiz "beq tomado: "
m2: .asciiz "beq no tomado: "
m3: .asciiz "bne tomado: "
m4: .asciiz "bne no tomado: "
m5: .asciiz "suma 1..5 = "

.text
main:
    # BEQ tomada -> 1
    addi $s0, $zero, 7
    addi $s1, $zero, 7
    beq  $s0, $s1, beq1_tomada
    addi $s2, $zero, 0x11
    j    beq1_fin
beq1_tomada:
    addi $s2, $zero, 0x01
beq1_fin:
    la   $a0, m1
    jal  imprimir_str
    add  $a0, $s2, $zero
    jal  imprimir_dec
    jal  nueva_linea

    # BEQ no tomada -> 0
    addi $s0, $zero, 7
    addi $s1, $zero, 8
    beq  $s0, $s1, beq2_tomada
    addi $s2, $zero, 0x00
    j    beq2_fin
beq2_tomada:
    addi $s2, $zero, 0x22
beq2_fin:
    la   $a0, m2
    jal  imprimir_str
    add  $a0, $s2, $zero
    jal  imprimir_dec
    jal  nueva_linea

    # BNE tomada -> 2
    addi $s0, $zero, 3
    addi $s1, $zero, 4
    bne  $s0, $s1, bne1_tomada
    addi $s2, $zero, 0x33
    j    bne1_fin
bne1_tomada:
    addi $s2, $zero, 0x02
bne1_fin:
    la   $a0, m3
    jal  imprimir_str
    add  $a0, $s2, $zero
    jal  imprimir_dec
    jal  nueva_linea

    # BNE no tomada -> 3
    addi $s0, $zero, 9
    addi $s1, $zero, 9
    bne  $s0, $s1, bne2_tomada
    addi $s2, $zero, 0x03
    j    bne2_fin
bne2_tomada:
    addi $s2, $zero, 0x44
bne2_fin:
    la   $a0, m4
    jal  imprimir_str
    add  $a0, $s2, $zero
    jal  imprimir_dec
    jal  nueva_linea

    # Bucle hacia atras: suma 1+2+3+4+5 = 15
    addi $s0, $zero, 5
    add  $s1, $zero, $zero
bucle:
    add  $s1, $s1, $s0
    addi $s0, $s0, -1
    bne  $s0, $zero, bucle
    la   $a0, m5
    jal  imprimir_str
    add  $a0, $s1, $zero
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
