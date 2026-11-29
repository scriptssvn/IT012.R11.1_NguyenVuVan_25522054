# Ho Ten: Le Thi Kim Ngan MSSV: 25521178 - Muc dich: Tinh va in ra man hinh dien nang tieu thu cua tung thang, thang co dien nang lon nhat va tong dien nang.
# Ma nguon 7
.data
m1:      .asciiz "Thang "
m2:      .asciiz ": "
mt:      .asciiz "Tong: "
mm:      .asciiz "Thang cao nhat: "
lp:      .asciiz " ("
rp:      .asciiz ")"
nl:      .asciiz "\n"
reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
usage:   .space 48

# Ma nguon 8 – dien nang tung thang
.text
.globl main
main:
la   $s0, reading
la   $s1, usage
addi $s2, $zero, 0    # i = 0
addi $s3, $zero, 12   # n = 12 thang
addi $s4, $zero, 0    # tong = 0
addi $s5, $zero, 0    # max = 0
addi $s6, $zero, 0    # thang max = 0
Loop:
beq  $s2, $s3, Done
sll  $t1, $s2, 2      # $t1 = 4*i
add  $t2, $t1, $s0    # dia chi reading[i]
lw   $t3, 0($t2)      # reading[i]
lw   $t4, 4($t2)      # reading[i+1]
sub  $t5, $t4, $t3    # dien nang thang i+1
add  $t6, $t1, $s1    # dia chi usage[i]
sw   $t5, 0($t6)
li   $v0, 4
la   $a0, m1
syscall
li   $v0, 1
addi $a0, $s2, 1
syscall
li   $v0, 4
la   $a0, m2
syscall
li   $v0, 1
add  $a0, $t5, $zero
syscall
li   $v0, 4
la   $a0, nl
syscall
add  $s4, $s4, $t5    # tong += usage
slt  $t7, $s5, $t5    # max < usage ?
beq  $t7, $zero, Skip
add  $s5, $t5, $zero  # max = usage
addi $s6, $s2, 1      # thang max = i+1
Skip:
addi $s2, $s2, 1
j    Loop
Done:
li   $v0, 4
la   $a0, mt
syscall
li   $v0, 1
add  $a0, $s4, $zero
syscall
li   $v0, 4
la   $a0, nl
syscall
li   $v0, 4
la   $a0, mm
syscall
li   $v0, 1
add  $a0, $s6, $zero
syscall
li   $v0, 4
la   $a0, lp
syscall
li   $v0, 1
add  $a0, $s5, $zero
syscall
li   $v0, 4
la   $a0, rp
syscall
li   $v0, 4
la   $a0, nl
syscall
li   $v0, 10
syscall


