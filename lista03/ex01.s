.data
	entrada01: .asciiz "\n Digite o comprimento: "
	entrada02: .asciiz "\n Digite a largura: "
	entrada03: .asciiz "\n Digite a altura: "
	saida: .asciiz "\n O volume é: "
.text
main:
	#Recebendo o comprimento
	li $v0 , 4
	la $a0 , entrada01
	syscall
	
	#Leitura 
	li $v0 , 5
	syscall
	add $t0 , $v0 , 0 #Cópia para v0
	
	#Recebendo a largura
	li $v0 , 4
	la $a0 , entrada02
	syscall
	
	#Leitura
	li $v0 , 5
	syscall
	add $t1 , $v0 , 0 #Cópia para v0
	
	#Recebendo a altura
	li $v0 , 4
	la $a0 , entrada03
	syscall
	
	#Leitura
	li $v0 , 5
	syscall
	add $t2 , $v0 , 0 #Cópia para v0
	
	#Cálculo do volume
	mul $s0 , $t0 , $t1
	mul $s0 , $s0 , $t2
	
	#Saída
	li $v0 , 4
	la $a0 , saida
	syscall
	li $v0 , 1
	add $a0 , $zero , $s0
	syscall