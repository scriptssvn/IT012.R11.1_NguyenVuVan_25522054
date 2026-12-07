# Ho ten: Nguyen Vu Van MSSV: 25522054
# Muc dich: Tinh tong cac phan tu trong mang 12 so nguyen bang ham de quy va in ket qua ra man hinh.
# Ma nguon MR
.data
usage_arr: .word 95, 110, 140, 165, 205, 240, 255, 230, 185, 150, 120, 100
nl: .asciiz "\n"

.text
.globl main
main:
    la   $a0, usage_arr
    li   $a1, 12
    jal  sum_rec
    add  $t0, $v0, $zero
    li   $v0, 1
    add  $a0, $t0, $zero
    syscall
    li   $v0, 4
    la   $a0, nl
    syscall
    li   $v0, 10
    syscall

# sum_rec: $a0 = dia chi phan tu dau, $a1 = so phan tu, tra ve $v0 = tong
# sum(0) = 0; sum(n) = phan_tu_dau + sum(n-1)
# thanh ghi su dung: $t0; khung ngan xep 8 byte: $ra 4, $a0 0
sum_rec:
    beq  $a1, $zero, base    # truong hop co so: chua cap phat khung
    addi $sp, $sp, -8
    sw   $ra, 4($sp)
    sw   $a0, 0($sp)         # cat dia chi phan tu dau
    addi $a0, $a0, 4         # bo phan tu dau
    addi $a1, $a1, -1
    jal  sum_rec             # $v0 = tong n-1 phan tu con lai
    lw   $a0, 0($sp)
    lw   $t0, 0($a0)         # phan tu dau
    add  $v0, $v0, $t0
    lw   $ra, 4($sp)
    addi $sp, $sp, 8
    jr   $ra
base:
    li   $v0, 0
    jr   $ra