	.file	1 "/home/student/SimpleScalar/matrix.c"

 # GNU C 2.7.2.3 [AL 1.1, MM 40, tma 0.1] SimpleScalar running sstrix compiled by GNU C

 # Cc1 defaults:
 # -mgas -mgpOPT

 # Cc1 arguments (-G value = 8, Cpu = default, ISA = 1):
 # -quiet -dumpbase -o

gcc2_compiled.:
__gnu_compiled_c:
	.sdata
	.align	2
$LC0:
	.word	0xa55b292000000000		# 0 (float)
	.text
	.align	2
	.globl	generate_matrix
	.sdata
	.align	2
$LC1:
	.ascii	"%6.2f \000"
	.align	2
$LC2:
	.ascii	"\n\000"
	.text
	.align	2
	.globl	print_matrix
	.align	2
	.globl	multiply_matrices
	.rdata
	.align	2
$LC3:
	.ascii	"Matrix A:\n\000"
	.align	2
$LC4:
	.ascii	"\n"
	.ascii	"Matrix B:\n\000"
	.align	2
$LC5:
	.ascii	"\n"
	.ascii	"Result Matrix C = A * B:\n\000"
	.text
	.align	2
	.globl	main

	.text

	.loc	1 7
	.ent	generate_matrix
generate_matrix:
	.frame	$fp,32,$31		# vars= 8, regs= 2/0, args= 16, extra= 0
	.mask	0xc0000000,-4
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sw	$31,28($sp)
	sw	$fp,24($sp)
	move	$fp,$sp
	sw	$4,32($fp)
	sw	$0,16($fp)
$L2:
	lw	$2,16($fp)
	slt	$3,$2,32
	bne	$3,$0,$L5
	j	$L3
$L5:
	.set	noreorder
	nop
	.set	reorder
	sw	$0,20($fp)
$L6:
	lw	$2,20($fp)
	slt	$3,$2,32
	bne	$3,$0,$L9
	j	$L7
$L9:
	jal	rand
	lw	$4,16($fp)
	lw	$3,20($fp)
	move	$5,$3
	sll	$3,$5,2
	sll	$5,$4,7
	lw	$6,32($fp)
	addu	$4,$5,$6
	addu	$3,$3,$4
	li	$5,0x51eb851f		# 1374389535
	mult	$2,$5
	mfhi	$7
	mflo	$6
	srl	$8,$7,0
	move	$9,$0
	sra	$4,$8,5
	sra	$5,$2,31
	subu	$4,$4,$5
	move	$6,$4
	sll	$5,$6,1
	addu	$5,$5,$4
	sll	$6,$5,3
	addu	$6,$6,$4
	sll	$4,$6,2
	subu	$2,$2,$4
	mtc1	$2,$f0
	#nop
	cvt.s.w	$f0,$f0
	l.s	$f2,$LC0
	div.s	$f0,$f0,$f2
	s.s	$f0,0($3)
$L8:
	lw	$3,20($fp)
	addu	$2,$3,1
	move	$3,$2
	sw	$3,20($fp)
	j	$L6
$L7:
$L4:
	lw	$3,16($fp)
	addu	$2,$3,1
	move	$3,$2
	sw	$3,16($fp)
	j	$L2
$L3:
$L1:
	move	$sp,$fp			# sp not trusted here
	lw	$31,28($sp)
	lw	$fp,24($sp)
	addu	$sp,$sp,32
	j	$31
	.end	generate_matrix

	.loc	1 14
	.ent	print_matrix
print_matrix:
	.frame	$fp,32,$31		# vars= 8, regs= 2/0, args= 16, extra= 0
	.mask	0xc0000000,-4
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sw	$31,28($sp)
	sw	$fp,24($sp)
	move	$fp,$sp
	sw	$4,32($fp)
	sw	$0,16($fp)
$L11:
	lw	$2,16($fp)
	slt	$3,$2,32
	bne	$3,$0,$L14
	j	$L12
$L14:
	sw	$0,20($fp)
$L15:
	lw	$2,20($fp)
	slt	$3,$2,32
	bne	$3,$0,$L18
	j	$L16
$L18:
	lw	$3,16($fp)
	lw	$2,20($fp)
	move	$4,$2
	sll	$2,$4,2
	sll	$4,$3,7
	lw	$5,32($fp)
	addu	$3,$4,$5
	addu	$2,$2,$3
	l.s	$f2,0($2)
	cvt.d.s	$f0,$f2
	la	$4,$LC1
	dmfc1	$6,$f0
	jal	printf
$L17:
	lw	$3,20($fp)
	addu	$2,$3,1
	move	$3,$2
	sw	$3,20($fp)
	j	$L15
$L16:
	la	$4,$LC2
	jal	printf
$L13:
	lw	$3,16($fp)
	addu	$2,$3,1
	move	$3,$2
	sw	$3,16($fp)
	j	$L11
$L12:
$L10:
	move	$sp,$fp			# sp not trusted here
	lw	$31,28($sp)
	lw	$fp,24($sp)
	addu	$sp,$sp,32
	j	$31
	.end	print_matrix

	.loc	1 24
	.ent	multiply_matrices
multiply_matrices:
	.frame	$fp,24,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x40000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,24
	sw	$fp,16($sp)
	move	$fp,$sp
	sw	$4,24($fp)
	sw	$5,28($fp)
	sw	$6,32($fp)
	sw	$0,0($fp)
$L20:
	lw	$2,0($fp)
	slt	$3,$2,32
	bne	$3,$0,$L23
	j	$L21
$L23:
	.set	noreorder
	nop
	.set	reorder
	sw	$0,4($fp)
$L24:
	lw	$2,4($fp)
	slt	$3,$2,32
	bne	$3,$0,$L27
	j	$L25
$L27:
	lw	$3,0($fp)
	lw	$2,4($fp)
	move	$4,$2
	sll	$2,$4,2
	sll	$4,$3,7
	lw	$5,32($fp)
	addu	$3,$4,$5
	addu	$2,$2,$3
	sw	$0,0($2)
	sw	$0,8($fp)
$L28:
	lw	$2,8($fp)
	slt	$3,$2,32
	bne	$3,$0,$L31
	j	$L29
$L31:
	lw	$3,0($fp)
	lw	$2,4($fp)
	move	$4,$2
	sll	$2,$4,2
	sll	$4,$3,7
	lw	$5,32($fp)
	addu	$3,$4,$5
	addu	$2,$2,$3
	lw	$4,0($fp)
	lw	$3,4($fp)
	move	$5,$3
	sll	$3,$5,2
	sll	$5,$4,7
	lw	$6,32($fp)
	addu	$4,$5,$6
	addu	$3,$3,$4
	lw	$5,0($fp)
	lw	$4,8($fp)
	move	$6,$4
	sll	$4,$6,2
	sll	$6,$5,7
	lw	$7,24($fp)
	addu	$5,$6,$7
	addu	$4,$4,$5
	lw	$6,8($fp)
	lw	$5,4($fp)
	move	$7,$5
	sll	$5,$7,2
	sll	$7,$6,7
	lw	$8,28($fp)
	addu	$6,$7,$8
	addu	$5,$5,$6
	l.s	$f0,0($4)
	l.s	$f2,0($5)
	mul.s	$f0,$f0,$f2
	l.s	$f2,0($3)
	add.s	$f0,$f2,$f0
	s.s	$f0,0($2)
$L30:
	lw	$3,8($fp)
	addu	$2,$3,1
	move	$3,$2
	sw	$3,8($fp)
	j	$L28
$L29:
$L26:
	lw	$3,4($fp)
	addu	$2,$3,1
	move	$3,$2
	sw	$3,4($fp)
	j	$L24
$L25:
$L22:
	lw	$3,0($fp)
	addu	$2,$3,1
	move	$3,$2
	sw	$3,0($fp)
	j	$L20
$L21:
$L19:
	move	$sp,$fp			# sp not trusted here
	lw	$fp,16($sp)
	addu	$sp,$sp,24
	j	$31
	.end	multiply_matrices

	.loc	1 34
	.ent	main
main:
	.frame	$fp,12320,$31		# vars= 12296, regs= 2/0, args= 16, extra= 0
	.mask	0xc0000000,-4
	.fmask	0x00000000,0
	subu	$sp,$sp,12320
	sw	$31,12316($sp)
	sw	$fp,12312($sp)
	move	$fp,$sp
	jal	__main
	move	$4,$0
	jal	time
	move	$4,$2
	jal	srand
	addu	$4,$fp,16
	jal	generate_matrix
	addu	$2,$fp,4112
	move	$4,$2
	jal	generate_matrix
	addu	$2,$fp,4112
	addu	$3,$fp,8208
	addu	$4,$fp,16
	move	$5,$2
	move	$6,$3
	jal	multiply_matrices
	la	$4,$LC3
	jal	printf
	addu	$4,$fp,16
	jal	print_matrix
	la	$4,$LC4
	jal	printf
	addu	$2,$fp,4112
	move	$4,$2
	jal	print_matrix
	la	$4,$LC5
	jal	printf
	addu	$2,$fp,8208
	move	$4,$2
	jal	print_matrix
	move	$2,$0
	j	$L32
$L32:
	move	$sp,$fp			# sp not trusted here
	lw	$31,12316($sp)
	lw	$fp,12312($sp)
	addu	$sp,$sp,12320
	j	$31
	.end	main
