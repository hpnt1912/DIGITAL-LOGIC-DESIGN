# beq_xa5.asm - beq nhay xa 5 lenh (2 lenh bi xoa + 3 lenh bi bo qua)
# Ket qua cuoi: $1=4 $2=4 $3=1 $4=8 $5=5 $6=9 $7=7

        .text
        .globl  main
main:
        addi    $1, $0, 4          # 00  20010004  $1 = 4
        addi    $2, $0, 4          # 04  20020004  $2 = 4
        beq     $1, $2, target     # 08  10220005  4 == 4 -> nhay toi 0x20 (qua 5 lenh)
        addi    $3, $0, 0xAA       # 0C  200300AA  bi xoa (flush)   - neu $3 = AA la sai
        addi    $4, $0, 0xBB       # 10  200400BB  bi xoa (flush)   - neu $4 = BB la sai
        addi    $5, $0, 0xCC       # 14  200500CC  bi bo qua        - neu $5 = CC la sai
        addi    $6, $0, 0xDD       # 18  200600DD  bi bo qua        - neu $6 = DD la sai
        addi    $7, $0, 0xEE       # 1C  200700EE  bi bo qua        - neu $7 = EE la sai
target:
        addi    $3, $0, 1          # 20  20030001  $3 = 1
        add     $4, $1, $2         # 24  00222020  $4 = 8
        beq     $3, $1, far        # 28  10610004  1 != 4 -> khong nhay
        addi    $5, $0, 5          # 2C  20050005  $5 = 5
        or      $6, $4, $3         # 30  00833025  $6 = 8 OR 1 = 9
        addi    $7, $0, 7          # 34  20070007  $7 = 7
done:
        beq     $0, $0, done       # 38  1000FFFF  dung tai cho
far: