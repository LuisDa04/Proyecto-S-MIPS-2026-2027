# $zero inmutable y syscall 11 (print char).
.data
dec_potencias: .word 1000000000, 100000000, 10000000, 1000000, 100000, 10000, 1000, 100, 10, 1, 0
m1: .asciiz "$zero = "
m2: .asciiz "and con $zero = "
m3: .asciiz "chars: "

.text
main:
    add  $zero, $zero, $zero
    addi $zero, $zero, 99
    ori  $zero, $zero, 0xffff
    la   $a0, m1
    jal  imprimir_str
    add  $a0, $zero, $zero
    jal  imprimir_dec         # esperado: 0
    jal  nueva_linea
    la   $a0, m2
    jal  imprimir_str
    addi $a0, $zero, -1
    and  $a0, $a0, $zero
    jal  imprimir_dec         # esperado: 0
    jal  nueva_linea

    la   $a0, m3
    jal  imprimir_str
    addi $a0, $zero, 65       # 'A'
    addi $v0, $zero, 11
    syscall
    addi $a0, $zero, 90       # 'Z'
    addi $v0, $zero, 11
    syscall
    addi $a0, $zero, 10       # salto de linea
    addi $v0, $zero, 11
    syscall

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
