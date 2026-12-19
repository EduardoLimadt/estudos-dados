'''
Calculo do IMC
'''
nome = 'Eduardo Lima'
altura = 1.75
peso = 80
imc = peso / (altura * altura)

print(nome, 'tem', altura,'de altura')
print('Pesa', peso, 'Kg')
print('Seu imc é: ', round(imc, 2))