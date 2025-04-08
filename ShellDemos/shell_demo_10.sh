#!/opt/homebrew/bin/bash

## making functions

sum() {
    num1=$1
    num2=$2

    echo "Sum is $(($num1+$num2))"
}

sum 10 20

## Arguments passing
echo "First argument is $1"
echo "Second argument is $2"
echo "All arguments are : $@"
echo "Number of arguments are : $#"