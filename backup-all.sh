#!/bin/bash


# v0.01

check_arguments() {
if [ "$#" -ne 1 ]; then
echo "usage: ./backup-all.sh <backup_folder>"
exit 1
fi

}

backup_command() {
if [ ! -d "$1" ]; then
echo "Error: Destination Folder '$1' does not exist."
exit 1
fi

count=0
for file in *.txt
do
if [ -f "$file" ]; then
echo "Copying: $file"
cp "$file" "$1"
count=$((count + 1))
fi
done

echo

if [ "$count" -eq 0 ]; then
    echo "No .txt files found to back up."
    exit 0
fi

echo
echo "Total Files backed up: $count"
echo "Backup completed successfully!"

}

main() {
check_arguments "$@"
backup_command "$1"
}
main "$@"
