#!/opt/homebrew/bin/bash

## Conditional Statements
read -p "Enter Total Obtainable marks in subject : " total_marks
read -p "Enter marks obtained : " marks

percentage=$(echo "scale=2; $marks/$total_marks" | bc)
percentage=$(echo "$percentage * 100" | bc)
echo $percentage

if [ "$(echo "$percentage > 50" | bc)" -eq 1 ]
then
    echo "Passed"
else
    echo "Failed"
fi

# ## simpler form
# if [ $marks -gt 50 ]
# then
#     echo "Passed !!"
# else
#     echo "Failed !"
# fi

if [ "$(echo "$percentage > 65" | bc)" -eq 1 ]
then
    echo "First Division"
elif [ "$(echo "$percentage > 50" | bc)" -eq 1 ]
then
    echo "Second Division"
else
    echo "Third Division"
fi
