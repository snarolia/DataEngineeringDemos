#!/opt/homebrew/bin/bash

## loops

for i in 1 2 3 4 5
do
    echo "Number is : $i"
done

for name in Oliver Bruce Barry
do
    echo "Caped $name"
done

for name in Oliver Bruce "Barry Allen"
do
    echo "Caped $name"
done

for i in {1..30}
do
    echo "Number is : $i"
done