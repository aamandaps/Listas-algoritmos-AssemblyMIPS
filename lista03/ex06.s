.data
	entrada: .asciiz "\n Digite um número: "
	saida01: .asciiz "\n O maior número é: " 
	saida02: .asciiz "\n O menor número é: " 
.text
main:
	#Entrada para definir os valores
	li $t1 , 1 #CONTADOR
	
	#Recebendo 
	li $v0 , 4
	la $a0 , entrada
	syscall
	
	#Leitura 
	li $v0 , 5
	syscall
	add $s0 , $v0 , 0 #Cópia para v0
	
	bltz $s0 , main
	
	#Valores para a comparação
	add $s1 , $s0 , 0 #MAIOR
	add $s2 , $s0 , 0 #MENOR
	
	li $t1 , 2
	
enquanto: 
	bgt $t1 , 10 , fimloop
	
	#Recebendo 
	li $v0 , 4
	la $a0 , entrada
	syscall
	
	#Leitura 
	li $v0 , 5
	syscall
	add $s0 , $v0 , 0 #Cópia para v0
	
	bgt $s0 , $s1 , novoMaior #num>maior,entao...
	
	blt $s0 , $s2 , novoMenor #num<menor,entao...
	
	j incrementa
	
novoMaior:
	add $s1 , $s0 , 0 #Maior = s1
	
	j incrementa
	
novoMenor:
	add $s2 , $s0 , 0 #Menor = s2
	
	j incrementa

incrementa:
	addi $t1 , $t1 , 1
	
	j enquanto
	
fimloop:
	#Saída do maior
	li $v0 , 4
	la $a0 , saida01
	syscall
	li $v0 , 1 
	add $a0 , $zero , $s1
	syscall
	
	#Saída do menor
	li $v0 , 4
	la $a0 , saida02
	syscall
	li $v0 , 1 
	add $a0 , $zero , $s2
	syscall
	
	 
