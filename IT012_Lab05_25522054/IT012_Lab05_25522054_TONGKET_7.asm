# Ma nguon 7 -- sum2: $v0 = tier($a0) + tier($a1) (CHUA SUA)
sum2:
  addi $sp, $sp, -4
  sw   $ra, 0($sp)
  jal  tier
  add  $s0, $v0, $zero
  add  $a0, $a1, $zero
  jal  tier
  add  $v0, $s0, $v0
  lw   $ra, 0($sp)
  jr   $ra

# Ma nguon 7 (da sua) -- sum2: $v0 = tier($a0) + tier($a1)
# thanh ghi su dung: $s0 (ket qua tier dau), $s1 (giu $a1 qua loi goi)
sum2:
    addi $sp, $sp, -12       # cap phat khung 3 tu
    sw   $ra, 8($sp)
    sw   $s0, 4($sp)         # sua loi 1: cat $s0 cua thu tuc goi
    sw   $s1, 0($sp)         # cat $s1 se dung de giu $a1
    add  $s1, $a1, $zero     # sua loi 3: giu $a1 truoc loi goi dau
    jal  tier                # tier($a0)
    add  $s0, $v0, $zero
    add  $a0, $s1, $zero     # lay $a1 da giu
    jal  tier                # tier($a1)
    add  $v0, $s0, $v0
    lw   $s1, 0($sp)         # khoi phuc
    lw   $s0, 4($sp)
    lw   $ra, 8($sp)
    addi $sp, $sp, 12        # sua loi 2: giai phong khung
    jr   $ra
