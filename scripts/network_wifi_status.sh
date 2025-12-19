#!/usr/bin/env bash
# con show --active | grep ' vpn ' | cut -f1 -d' ')"

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

source $CURRENT_DIR/shared.sh

print_current_network_name() {
	local wifi_uuid="$(LANG= LC_ALL= nmcli --fields type,uuid con show --active | awk '/wifi /{print $2}')"
	local wifi_name="$(nmcli con show $wifi_uuid | awk '/802-11-wireless.ssid:/{print $2}')"
	local lan_name="$(LANG= LC_ALL= nmcli --fields name,type con show --active | awk '/ ethernet /{print $1}')"
	test -n "${wifi_name}" || wifi_name="off"
	test -n "${lan_name}" && lan_name="LAN+"
	echo "${lan_name}${wifi_name}"
}

main() {
	print_current_network_name
}
main
