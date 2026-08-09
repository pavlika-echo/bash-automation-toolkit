#!/bin/bash

check_arguments() {
if [ "$#" -ne 1 ]; then
echo
echo "Usage: ./log-backup.sh <Destination_folder>"
echo
exit 1
fi
}

main_command() {

if [ ! -d "$1" ]; then
echo "Error: Destination folder '$1' does not exist!"
echo
exit 1
fi


count=0
for file in *.log
do
if [ -f "$file" ]; then 
echo
echo "Copying: $file"
cp "$file" "$1"
count=$((count + 1))
fi
done

echo
echo "Total log files backed up: $count"
echo "backup completed successfully!"
}

main() {
check_arguments "$@"
main_command "$1"
}
main "$@"
