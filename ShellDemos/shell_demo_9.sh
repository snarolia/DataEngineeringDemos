#!/opt/homebrew/bin/bash

CSV_FILE='/Users/siddharthnarolia/Projects/Github/DataEngineeringDemos/sample_files/personal_details.csv'

while IFS="," read id name age
do
    echo "id : $id, name : $name, age : $age"
done < $CSV_FILE