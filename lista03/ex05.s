.data
	entrada01: .asciiz "\nDigite um número: "
	entrada02: .asciiz "\nDigite um outro número: "
	saida: .asciiz "\nA somatória é: "
.text
main:
	#Recebendo valor 1
	li $v0 , 4
	la $a0 , entrada01
	syscall
	
	#Leitura 
	li $v0 , 5
	syscall
	add $t1 , $v0 , 0 #Cópia para v0
	
	#Recebendo valor 2 
	li $v0 , 4
	la $a0 , entrada02
	syscall
	
	#Leitura 
	li $v0 , 5
	syscall
	add $t2 , $v0 , 0 #Cópia para v0
	
	#Verificando
	ble $t1 , $t2 , entao
	
	add $s1 , $t1 , 0 #MAIOR = t1
	add $s2 , $t2 , 0 #MENOR = t2
	
	j continua
	
entao:
	add $s1 , $t2 , 0 #MAIOR = t2
	add $s2	 , $t1 , 0 #MENOR = t1
	
continua: 
	li $s0 , 0 #Armazena a soma
	add $s3 , $s2 , 0 # s3 armazena o menor (CONTADOR)
	
loop:
	bgt $s3, $s1 , fim
	
	#Verificando se eh impar
	rem $t0 , $s3 , 2 # t0 pega o resto da div
	beq $t0 , 0 , pula
	
	add $s0 , $s0 , $s3 # Incrementando a soma
pula:
	addi $s3 , $s3 , 1 # Incrementando o contador
	j loop
	
fim: 
	#Saída
	li $v0 , 4
	la $a0 , saida
	syscall
	li $v0 , 1 
	add $a0 , $zero , $s0
	syscall 
	

	
