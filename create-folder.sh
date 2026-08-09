#!/bin/bash
check_argument() {
if [ "$#" -ne 1 ]; then
echo
echo "Usage: ./create-folder.sh <folder_name>"
echo
exit 1
fi
}
main_command() {
if [ -d "$1" ]; then
echo
echo "Folder '$1' already exist."
echo
exit 1
fi

mkdir "$1"
echo "Folder '$1' successfully created."
}
main() {
check_argument "$@"
main_command "$1"
}
main "$@"
