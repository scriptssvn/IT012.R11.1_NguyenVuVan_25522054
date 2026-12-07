# Ho ten: Nguyen Vu Van MSSV: 25522054
# Muc dich: Minh hoa goi thu tuc bang jal va tro ve bang jr $ra. Thu tuc usage tinh dien nang = chi so cuoi - chi so dau, duoc goi hai lan (thang 1 va thang 2) de quan sat $ra va pc.
# Ma nguon 1 -- thu tuc usage
.data
nl: .asciiz "\n"
.text
.globl main
main:
  li   $a0, 1000        # chi so dau thang 1
  li   $a1, 1095        # chi so cuoi thang 1
  jal  usage
  add  $a0, $v0, $zero
  li   $v0, 1
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  li   $a0, 1095        # chi so dau thang 2
  li   $a1, 1205        # chi so cuoi thang 2
  jal  usage
  add  $a0, $v0, $zero
  li   $v0, 1
  syscall
  li   $v0, 10
  syscall
# usage: $a0 = chi so dau, $a1 = chi so cuoi, $v0 = dien nang
usage:
  sub  $v0, $a1, $a0
  jr   $ra
