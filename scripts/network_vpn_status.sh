#!/usr/bin/env bash

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

source $CURRENT_DIR/shared.sh

print_current_vpn_name() {
	local vpn_name="$(LANG= LC_ALL= nmcli --fields name,state,type con show --active | awk '/ vpn /{print $1,$2}' | sed -e 's/ activated//')"
	test -n "${vpn_name}" || vpn_name="off"
	echo "${vpn_name}"
}

main() {
	print_current_vpn_name
}
main
