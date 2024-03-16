# con show --active | grep ' vpn ' | cut -f1 -d' ')"!/usr/bin/env bash

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

source $CURRENT_DIR/shared.sh

print_current_network_name() {
	local wifi_name="$(LANG= LC_ALL= nmcli --fields name,state,type con show --active | awk '/ wifi /{print $1,$2}' | sed -e 's/ activated//')"
	local lan_name="$(LANG= LC_ALL= nmcli --fields name,type con show --active | awk '/ ethernet /{print $1}')"
	test -n "${wifi_name}" || wifi_name="off"
	test -n "${lan_name}" && lan_name="LAN+"
	echo "${lan_name}${wifi_name}"
}

main() {
	print_current_network_name
}
main
