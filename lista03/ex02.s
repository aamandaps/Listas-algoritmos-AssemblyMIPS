.data
	entrada: .asciiz "\n Digite a circunferência: "
	saida: .asciiz "\n A circunferência é: "
.text
main: 
	#Recebendo o raio
	li $v0 , 4
	la $a0 , entrada
	syscall
	
	#Leitura 
	li $v0 , 5
	syscall
	add $t0 , $v0 , 0 #Cópia para v0
	
	#Cálculo circunferência
	mul $s0 , $t0 , 6
	
	#Saída
	li $v0 , 4
	la $a0 , saida
	syscall
	li $v0 , 1
	add $a0 , $zero , $s0
	syscall