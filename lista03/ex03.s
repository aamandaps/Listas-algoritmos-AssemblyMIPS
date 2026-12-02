.data
	entrada01: .asciiz "\n Digite um número: "
	entrada02: .asciiz "\n Digite um outro número: "
	saida: .asciiz "\n A diferença é: "
.text
main:
	#Recebendo valor 1
	li $v0 , 4
	la $a0 , entrada01
	syscall
	
	#Leitura 
	li $v0 , 5
	syscall
	add $t0 , $v0 , 0 #Cópia para v0
	
	#Recebendo valor 2 
	li $v0 , 4
	la $a0 , entrada02
	syscall
	
	#Leitura 
	li $v0 , 5
	syscall
	add $t1 , $v0 , 0 #Cópia para v0
	
	#Verificando maior e menor
	bge $t0 , $t1 , entao
	j senao
	
entao:
	sub $s0 , $t0 , $t1
	
	#Saída
	li $v0 , 4
	la $a0 , saida
	syscall
	li $v0 , 1
	add $a0 , $zero , $s0
	syscall
	
	j fimse #Pula
	
senao:
	sub $s0 , $t1 , $t0
	
	#Saída
	li $v0 , 4
	la $a0 , saida
	syscall
	li $v0 , 1
	add $a0 , $zero , $s0
	syscall
	
	j fimse #Pula
	
fimse:
	
	
	
	