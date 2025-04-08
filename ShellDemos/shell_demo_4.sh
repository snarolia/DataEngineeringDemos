#!/opt/homebrew/bin/bash

## Dealing with User inputs
read -p "Enter your name : " name
echo "Hello $name"

## Arithematic Operations
## Need to use Let command

x=10
y=20
let mul=$x*$y
echo "multiplication : $mul"

## Reading user inputs for arithematics
read -p "Enter number 1 : " num1
read -p "Enter number 2 : " num2

echo "multiplication is $(($num1*$num2))"