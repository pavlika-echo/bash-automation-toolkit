#!/bin/bash

count_txt_files() {

count=0

for file in *.txt
do

if [ -e "$file" ]; then

echo "$file"
count=$((count + 1))
fi
done
echo ""
echo "Total text files: $count"
}

main() {
count_txt_files
}
main
