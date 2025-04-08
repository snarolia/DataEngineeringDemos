#!/opt/homebrew/bin/bash 

## Using constant (readonly) variables

readonly NAME="Siddharth"
echo "$NAME is the owner of this machine"
NAME="Oliver"
echo "$NAME is the new owner of this machine"

# Arrays
myArray=(1 10 45 "Siddharth")
echo "${myArray[0]}"
echo "${myArray[1]}"
echo "${myArray[2]}"
echo "${myArray[3]}"
echo "The lenght of array myArray is : ${#myArray[*]}"

<<comment
indexing of array : ${array[*]:starting_index:number_of_values_from_starting_index}
comment

## Retreiving 3 values starting from index 1
echo "3 values from second number that is 1st index is : ${myArray[*]:1:3}"

## Adding items to array
myArray+=(Oliver Bruce Barry)
echo "${myArray[*]}"

## Key-Value pair (like hashmap)
declare -A dict
dict=( [name]="Siddharth" [age]="32" [profession]="Data_Engineer" )
echo "${dict[name]} is ${dict[age]} years old working as a ${dict[profession]}"