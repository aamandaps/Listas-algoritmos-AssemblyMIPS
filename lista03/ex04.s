.data
	entrada01: .asciiz "\n Digite a primeira nota: "
	entrada02: .asciiz "\n Digite a segunda nota: "
	entrada03: .asciiz "\n Digite a terceira nota: "
	entrada04: .asciiz "\n Digite a quarta nota: "
	msg01: .asciiz "\n aprovado"
	msg02: .asciiz "\n exame"
	msg03: .asciiz "\n reprovado"
.text
main:
	#Recebendo a primeira nota
	li $v0 , 4
	la $a0 , entrada01
	syscall
	
	#Leitura a primeira nota
	li $v0 , 5
	syscall
	div $t1 , $v0 , 4
	
	#Recebendo a segunda nota
	li $v0 , 4
	la $a0 , entrada02
	syscall
	
	#Leitura a segunda nota
	li $v0 , 5
	syscall
	div $t2 , $v0 , 4
	
	#Recebendo a terceira nota
	li $v0 , 4
	la $a0 , entrada03
	syscall
	
	#Leitura a terceira nota
	li $v0 , 5
	syscall
	div $t3 , $v0 , 4
	
	#Recebendo a quarta nota
	li $v0 , 4
	la $a0 , entrada04
	syscall
	
	#Leitura a primeira nota
	li $v0 , 5
	syscall
	div $t4 , $v0 , 4
	
	#Somando a média
	add $s0 , $t1 , $t2
	add $s0 , $s0 , $t3
	add $s0 , $s0 , $t4
	 
	bge $s0 , 6 , aprovado
	bge $s0 , 3 , exame
	j reprovado
	
aprovado:
	#Saída
	li $v0 , 4
	la $a0 , msg01
	syscall
	j fimse
	
exame: 
	#Saída
	li $v0 , 4
	la $a0 , msg02
	syscall
	j fimse
reprovado:

	#Saída
	li $v0 , 4
	la $a0 , msg03
	syscall
	j fimse
	
fimse:
