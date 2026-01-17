    .section .text
    .globl _start

_start:
    li t0, 0x12345678   # valor sentinela
    li t1, 0x9abcdef0

loop:
    add t2, t0, t1      # operação visível no GDB
    j loop              # loop infinito

