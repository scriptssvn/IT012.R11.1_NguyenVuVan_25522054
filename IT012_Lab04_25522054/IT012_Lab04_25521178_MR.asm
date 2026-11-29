# Ho Ten: Le Thi Kim Ngan MSSV: 25521178 - Muc dich: Thong ke so thang theo 4 bac.
# Ma nguon 7 (Phan du lieu)
.data
m1:      .asciiz "Thang "
m2:      .asciiz ": "
mt:      .asciiz "Tong: "
mm:      .asciiz "Thang cao nhat: "
lp:      .asciiz " ("
rp:      .asciiz ")"
nl:      .asciiz "\n"
mb:      .asciiz "Bac "
reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
usage:   .space 48

cnt:     .word 0, 0, 0, 0

# Ma nguon 8 – dien nang tung thang
.text
.globl main
main:
  la   $s0, reading     # dia chi mang reading
  la   $s1, usage       # dia chi mang usage
  addi $s2, $zero, 0    # i = 0
  addi $s3, $zero, 12   # 12 thang
  addi $s4, $0, 0       # tong = 0
  addi $s5, $0, -1      # max = -1
  addi $s6, $0, 0       # thang max = 0
Loop:
  beq $s2, $s3, Done

  sll $t1, $s2, 2       # 4*i
  add $t2, $t1, $s0     # &reading[i]

  lw $t3, 0($t2)        # reading[i]
  lw $t4, 4($t2)        # reading[i+1]

  sub $t5, $t4, $t3     # dien nang thang i+1

  add $t6, $t1, $s1     # &usage[i]
  sw $t5, 0($t6)        # luu usage[i]

  add $s4, $s4, $t5     # cong don tong
  slt $t7, $s5, $t5     # kiem tra max
  beq $t7, $0, month
  add $s5, $t5, $0
  addi $s6, $s2, 1

  month:
  li $v0, 4
  la $a0, m1
  syscall

  li $v0, 1
  addi $a0, $s2, 1
  syscall

  li $v0, 4
  la $a0, m2
  syscall

  li $v0, 1
  add $a0, $t5, $zero
  syscall

  li $v0, 4
  la $a0, nl
  syscall

  addi $s2, $s2, 1
  j Loop

Done:
  li $v0, 4
  la $a0, mt
  syscall

  li $v0, 1
  add $a0, $s4, $0      # in tong
  syscall

  li $v0, 4
  la $a0, nl
  syscall

  li $v0, 4
  la $a0, mm
  syscall

  li $v0, 1
  add $a0, $s6, $0      # in thang max
  syscall

  li $v0, 4
  la $a0, lp
  syscall

  li $v0, 1
  add $a0, $s5, $0      # in dien nang max
  syscall

  li $v0, 4
  la $a0, rp
  syscall

  li $v0, 4
  la $a0, nl
  syscall

  la   $s7, cnt         # dia chi mang cnt
  addi $s2, $0, 0       # i = 0
  LoopBac:
        beq $s2, $s3, InBac
        sll $t1, $s2, 2
        add $t2, $t1, $s1
        lw $t3, 0($t2)          # lay usage[i]

        addi $t5, $0, 101       # Bac 1: <= 100
        slt $t6, $t3, $t5
        bne $t6, $0, Bac1

        addi $t5, $0, 151       # Bac 2: <= 150
        slt $t6, $t3, $t5
        bne $t6, $0, Bac2

        addi $t5, $0, 201       # Bac 3: <= 200
        slt $t6, $t3, $t5
        bne $t6, $0, Bac3

        j       Bac4            # Bac 4: > 200

 Bac1:
        addi $t4, $0, 0         # index 0
        j       Updatecnt
 Bac2:
        addi $t4, $0, 1         # index 1
        j       Updatecnt
 Bac3:
        addi $t4, $0, 2         # index 2
        j       Updatecnt
 Bac4:
        addi $t4, $0, 3         # index 3
        j       Updatecnt

 Updatecnt:
        sll $t5, $t4, 2
        add $t5, $t5, $s7       # &cnt[k]
        lw $t6, 0($t5)
        addi $t6, $t6, 1        # cnt[k]++
        sw $t6, 0($t5)

        addi $s2, $s2, 1
        j       LoopBac

 InBac:
        addi $s2, $0, 0         # j = 0
        addi $s3, $0, 4         # 4 bac
 LoopInBac:
        beq $s2, $s3, Exit

        li $v0, 4
        la $a0, mb
        syscall

        li $v0, 1
        addi $a0, $s2, 1        # so thu tu bac
        syscall

        li $v0, 4
        la $a0, m2
        syscall

        sll $t1, $s2, 2
        add $t2, $t1, $s7
        lw $a0, 0($t2)          # in cnt[j]
        li $v0, 1
        syscall

        li $v0, 4
        la $a0, nl
        syscall

        addi $s2, $s2, 1
        j       LoopInBac
 Exit:
        li   $v0, 10
        syscall