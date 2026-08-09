#!/bin/bash
check_arguments() {
if [ "$#" -ne 1 ]; then
echo "Usage: ./file-info.sh <file>"
fi
}

check_report() {
if [ ! -f "$1" ]; then
echo "Error: File '$1' does not exist."
exit 1
fi
echo "File:'$1' "
echo "Lines:"
wc -l "$1"

echo
echo "Words:"
wc -w "$1"
}
main() {
check_arguments "$#"
check_report "$1"
}
main "$@"
