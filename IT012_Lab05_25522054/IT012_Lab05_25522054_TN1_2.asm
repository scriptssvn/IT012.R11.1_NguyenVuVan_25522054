# Ho ten: Nguyen Vu Van MSSV: 25522054
# Muc dich: Viet thu tuc tier xac dinh bac gia dien tu dien nang (kWh) theo Bang 2; main nhap kWh, truyen tham so qua $a0, goi tier bang jal, nhan bac gia o $v0 roi in ket qua.
# Ma nguon 2 -- thu tuc tier
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "

.text
.globl main
main:
    li   $v0, 4
    la   $a0, prompt
    syscall
    li   $v0, 5            # doc kWh, ket qua o $v0
    syscall

    add  $a0, $v0, $zero   # tham so: dien nang
    jal  tier
    add  $t1, $v0, $zero   # giu bac gia (li $v0,4 se ghi de $v0)

    li   $v0, 4
    la   $a0, msg
    syscall
    li   $v0, 1
    add  $a0, $t1, $zero
    syscall

    li   $v0, 10
    syscall

# tier: $a0 = dien nang (kWh), tra ve $v0 = bac gia (1..4)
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