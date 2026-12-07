# Ho ten: Nguyen Vu Van MSSV: 25522054
# Muc dich: Khoi tao du lieu chi so dien 13 moc (12 thang), thiet lap gia tri kiem tra thanh ghi ($s0, $s2), goi thu tuc year_report va in tong dien nang ra man hinh.
# Ma nguon 5 -- bao cao ca nam (du lieu va main)
.data
reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
m1:  .asciiz "Thang "
m2:  .asciiz ": "
m3:  .asciiz " kWh - bac "
mt:  .asciiz "Tong: "
nl:  .asciiz "\n"
.text
.globl main
main:
  li   $s0, 111         # hai gia tri dung de kiem tra
  li   $s2, 222
  la   $a0, reading
  li   $a1, 12
  jal  year_report
  add  $t0, $v0, $zero  # tong dien nang
  li   $v0, 4
  la   $a0, mt
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  li   $v0, 10
  syscall

# Muc dich: Tinh dien nang tieu thu va xac dinh bac gia dien tung thang trong 1 nam, sau do in bao cao chi tiet va tong dien nang ca nam.
# Ma nguon 6 -- cac thu tuc (dat sau Ma nguon 5)
.data
reading: .word 960, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
m1: .asciiz "Thang "
m2: .asciiz ": "
m3: .asciiz " kWh - bac "
mt: .asciiz "Tong: "
nl: .asciiz "\n"

.text
.globl main
main:
    li   $s0, 111            # hai gia tri dung de kiem tra
    li   $s2, 222
    la   $a0, reading
    li   $a1, 12
    jal  year_report
    add  $t0, $v0, $zero     # tong dien nang
    li   $v0, 4
    la   $a0, mt
    syscall
    li   $v0, 1
    add  $a0, $t0, $zero
    syscall
    li   $v0, 4
    la   $a0, nl
    syscall
    li   $v0, 10
    syscall

# year_report: $a0 = dia chi reading, $a1 = so thang
# in tung thang, tra ve $v0 = tong dien nang
# thanh ghi su dung: $s0 = dia chi nen, $s1 = n, $s2 = i, $s3 = tong,
#                    $s4 = dien nang cua thang; $t0 (tam thoi)
# khung ngan xep 24 byte: $ra 20, $s0 16, $s1 12, $s2 8, $s3 4, $s4 0
year_report:
    addi $sp, $sp, -24       # mo dau: cap phat khung 6 tu
    sw   $ra, 20($sp)
    sw   $s0, 16($sp)
    sw   $s1, 12($sp)
    sw   $s2, 8($sp)
    sw   $s3, 4($sp)
    sw   $s4, 0($sp)
    add  $s0, $a0, $zero     # $s0 = dia chi reading
    add  $s1, $a1, $zero     # $s1 = n
    li   $s2, 0              # i = 0
    li   $s3, 0              # tong = 0
Loop:
    beq  $s2, $s1, Done      # thoat neu i == n
    sll  $t0, $s2, 2         # $t0 = 4*i
    add  $t0, $s0, $t0       # dia chi reading[i]
    lw   $a0, 0($t0)         # reading[i]
    lw   $a1, 4($t0)         # reading[i+1]
    jal  usage
    add  $s4, $v0, $zero     # giu dien nang cua thang
    add  $s3, $s3, $s4       # tong += dien nang
    add  $a0, $s4, $zero
    jal  tier                # $v0 = bac gia
    addi $a0, $s2, 1         # thang = i + 1
    add  $a1, $s4, $zero     # dien nang
    add  $a2, $v0, $zero     # bac gia
    jal  print_line
    addi $s2, $s2, 1         # i = i + 1
    j    Loop
Done:
    add  $v0, $s3, $zero     # tra ve tong
    lw   $s4, 0($sp)         # ket thuc: khoi phuc thanh ghi
    lw   $s3, 4($sp)
    lw   $s2, 8($sp)
    lw   $s1, 12($sp)
    lw   $s0, 16($sp)
    lw   $ra, 20($sp)
    addi $sp, $sp, 24        # giai phong khung
    jr   $ra

# usage: $a0 = chi so dau, $a1 = chi so cuoi, $v0 = dien nang
usage:
    sub  $v0, $a1, $a0
    jr   $ra

# tier: $a0 = dien nang (kWh), tra ve $v0 = bac gia (1..4)
# thanh ghi su dung: $t0
tier:
    slti $t0, $a0, 101
    beq  $t0, $zero, tier2
    li   $v0, 1
    jr   $ra
tier2:
    slti $t0, $a0, 151
    beq  $t0, $zero, tier3
    li   $v0, 2
    jr   $ra
tier3:
    slti $t0, $a0, 201
    beq  $t0, $zero, tier4
    li   $v0, 3
    jr   $ra
tier4:
    li   $v0, 4
    jr   $ra

# print_line (cho san): $a0 = thang, $a1 = dien nang, $a2 = bac
print_line:
    add  $t0, $a0, $zero
    li   $v0, 4
    la   $a0, m1
    syscall
    li   $v0, 1
    add  $a0, $t0, $zero
    syscall
    li   $v0, 4
    la   $a0, m2
    syscall
    li   $v0, 1
    add  $a0, $a1, $zero
    syscall
    li   $v0, 4
    la   $a0, m3
    syscall
    li   $v0, 1
    add  $a0, $a2, $zero
    syscall
    li   $v0, 4
    la   $a0, nl
    syscall
    jr   $ra

