#!/opt/homebrew/bin/bash 

## String operations

str='Hello World'
echo "length of string is ${#str}"
echo "string in upper case is ${str^^}"
echo "string in lower case is ${str,,}"

## word replacing in string
new_str=${str/World/Planet}
echo "New String :-------: $new_str"

<<comment
input:
new_str=${str/W/P}
echo "New String :-------: $new_str"
output:
Hello Porld
comment

## Slicing strings

echo "${str:2:3}"