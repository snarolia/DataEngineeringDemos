#!/opt/homebrew/bin/bash

## Iterate values from a file

FILE='/Users/siddharthnarolia/Projects/Github/DataEngineeringDemos/sample_files/sample_1.txt'

## Below will print individual words, because by default its trimmed on whitespace
for sentence in $(cat $FILE)
do
    echo "$sentence"
done

## reading lines
# mapfile -t lines < $FILE

# for line in "${lines[*]}":
# do
#     echo "$line\n"
# done

list=(1 2 4 Oliver Barry)
length=${#list[*]}
echo "length of list : $length"

for (( i=0;i<$length;i++ ))
do
    echo "Item is ${list[$i]}"
done


## Using while Loop

count=0
num=10

while [[ $count -le $num ]]
do
    echo "number is $count"
    let count++
done

i=0
while [[ $i -lt $length ]]
do
    echo "${list[$i]}"
    let i++
done

while read myVar
do
    echo "Value from file $myVar"
done<$FILE