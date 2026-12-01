.text
main:
    # Vetor a partir do endereco 0; pilha a partir de 256
    addi $sp, $zero, 256
    addi $a0, $zero, 0

    addi $t0, $zero, 38
    sw $t0, 0($a0)
    addi $t0, $zero, 27
    sw $t0, 4($a0)
    addi $t0, $zero, 43
    sw $t0, 8($a0)
    addi $t0, $zero, 3
    sw $t0, 12($a0)
    addi $t0, $zero, 9
    sw $t0, 16($a0)
    addi $t0, $zero, 82
    sw $t0, 20($a0)
    addi $t0, $zero, 10
    sw $t0, 24($a0)

    addi $a1, $zero, 0
    addi $a2, $zero, 6
    jal merge_sort
    add $zero, $zero, $zero

    j fim
    add $zero, $zero, $zero

# a0 = vetor, a1 = esq, a2 = dir
merge_sort:
    addi $sp, $sp, -24
    sw $ra, 0($sp)
    sw $a0, 4($sp)
    sw $a1, 8($sp)
    sw $a2, 12($sp)
    sw $s0, 16($sp)

    slt $t0, $a1, $a2
    beq $t0, $zero, retorna
    add $zero, $zero, $zero

    add $s0, $a1, $a2
    srl $s0, $s0, 1

    # metade esquerda
    add $a2, $s0, $zero
    jal merge_sort
    add $zero, $zero, $zero

    # metade direita
    lw $a0, 4($sp)
    addi $a1, $s0, 1
    lw $a2, 12($sp)
    jal merge_sort
    add $zero, $zero, $zero

    lw $a0, 4($sp)
    lw $a1, 8($sp)
    add $a2, $s0, $zero
    lw $a3, 12($sp)
    jal merge
    add $zero, $zero, $zero

retorna:
    lw $s0, 16($sp)
    lw $a2, 12($sp)
    lw $a1, 8($sp)
    lw $a0, 4($sp)
    lw $ra, 0($sp)
    addi $sp, $sp, 24
    jr $ra
    add $zero, $zero, $zero

# a0 = vetor, a1 = esq, a2 = meio, a3 = dir
merge:
    add $t0, $a1, $zero          # i: primeiro elemento da esquerda
    addi $t1, $a2, 1      # j: primeiro elemento da direita

compara:
    slt $t6, $t0, $t1
    beq $t6, $zero, fim_merge
    add $zero, $zero, $zero
    slt $t6, $a3, $t1
    bne $t6, $zero, fim_merge
    add $zero, $zero, $zero

    sll $t2, $t0, 2
    add $t2, $a0, $t2
    lw $t3, 0($t2)         # vetor[i]
    sll $t2, $t1, 2
    add $t2, $a0, $t2
    lw $t4, 0($t2)         # vetor[j]

    slt $t6, $t4, $t3
    beq $t6, $zero, avanca
    add $zero, $zero, $zero

    # Traz vetor[j] para a posicao i com trocas vizinhas
    add $t5, $t1, $zero

troca:
    sll $t2, $t5, 2
    add $t2, $a0, $t2
    lw $t3, -4($t2)
    lw $t4, 0($t2)
    sw $t4, -4($t2)
    sw $t3, 0($t2)
    addi $t5, $t5, -1
    slt $t6, $t0, $t5
    bne $t6, $zero, troca
    add $zero, $zero, $zero

    # A primeira metade cresceu uma posicao
    addi $t1, $t1, 1

avanca:
    addi $t0, $t0, 1
    j compara
    add $zero, $zero, $zero

fim_merge:
    jr $ra
    add $zero, $zero, $zero

# Le os valores ordenados para conferir nos registradores
fim:
    lw $t0, 0($a0)
    lw $t1, 4($a0)
    lw $t2, 8($a0)
    lw $t3, 12($a0)
    lw $t4, 16($a0)
    lw $t5, 20($a0)
    lw $t6, 24($a0)
