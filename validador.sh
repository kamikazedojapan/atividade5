#!/bin/bash

# Função validar email
valida_email() {
	if [[ $1 =~ ^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-z]{2,}$ ]]; then
		echo "Válido"
	else
		echo "Inválido"
	fi
}

# Função para validar cpf (formato simples)
valida_cpf() {
	if [[ $1 =~ ^[0-9]{11}$ ]]; then
		echo "Válido"
	else
		echo "Inválido - CPF deve ter 11 dígitos"
	fi
}

valida_data() {
	if [[ $1 =~ ^[0-9]{2}/[0-9]{2}/[0-9]{4}$ ]]; then
		echo "Válido"
	else
		echo "Inválido"
	fi 
}

echo "1 - Validar Email"
echo "2 - Validar CPF"
echo "3 - Validar Data"
echo "Escolha uma opção:"
read opcao

case $opcao in
	1)
	  echo "Digite email:"
	  read email
	  valida_email "$email"
	  ;;
	2)
	  echo "Digite CPF:"
	  read cpf
	  valida_cpf "$cpf"
	  ;;
	3)
	  echo "Digite a data:"
	  read data
	  valida_data "$data"
	  ;;
	*)
	  echo "Opção inválida"
	  ;;
esac
