#!/bin/bash

check_arguments() {
if [ "$#" -ne 2 ]; then
echo "Usage: back-file.sh/<OLD_NAME><NEW_NAME>"
exit 1

fi
}
copy_file() {
if [ ! -f "$1" ]; then

echo "Error: File '$1' does not exist."
exit 1
fi

if [ ! -f "$2" ]; then

echo "Error: Files '$2' does not exist."
exit 1
fi

cp "$1" "$2"
echo "File Successfully backuped"
echo "Old name: $1"
echo "New name: $2"

}

main() {
check_arguments "$@"
copy_file "$1" "$2"
}
main "$@"

