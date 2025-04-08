#!/opt/homebrew/bin/bash

## Case statements

echo "Hello to Prompt"
echo "a = To see the current date"
echo "b = To see the list of directory and files"

read choice
case $choice in
    a) date;;
    b) echo "Showing directory information"
        ls -lrt /
        echo "Directory information complete"
        ;;
    *) echo "Invalid Choice input"
esac

## Logical Operators
read -p "Enter your age : " age
read -p "Enter your country : " country

if [[ $age -ge 18 ]] && [[ ${country,,} == "india" ]] ## == is used for string comparision
then
    echo "You can vote"
else
    echo "You cannot vote"
fi

<<comment
condition1 && condition2 | condition3
means :: check condition2 only if condition1 is true, otherwise run condition3
comment

read -p "Enter your marks : " marks
[[ $marks -ge 40 ]] && echo "Passed" || echo "Not passed"