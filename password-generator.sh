#!/bin/bash

#create file to store passwords

passwords_file="/home/$(id -un)/password.txt"

#taking user input

read -p "Hello , please enter the length of the password (it must be more than 10): " length

#cheking if length is more than 10 

while [[ "${length}" -lt 10 ]] || ! [[ "${length}" =~ ^[0-9]+$ ]]
do
	read -p "please enter a number more than 10 : " length
done

#making passwords

echo "the passwords are : "
echo
echo "the passwords are : " >> "${passwords_file}"
echo >> "${passwords_file}"

for passes in {1..4}
do 
	password=$(< /dev/urandom tr -dc 'A-Za-z0-9_@#$%^&*()' | head -c $length)
	echo "password $passes : ${password}"
	echo "password $passes : ${password}" >> "${passwords_file}"
done

echo "you will find your passwords in your home directory"

exit 0
