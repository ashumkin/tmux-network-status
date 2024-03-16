#!/usr/bin/env bash

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

network_wifi_status="#($CURRENT_DIR/scripts/network_wifi_status.sh)"
network_wifi_status_interpolation_string="\#{network_wifi}"

network_vpn_status="#($CURRENT_DIR/scripts/network_vpn_status.sh)"
network_vpn_status_interpolation_string="\#{network_vpn}"

source $CURRENT_DIR/scripts/shared.sh

do_interpolation() {
	local string="$1"
	local interpolated="${string/$network_wifi_status_interpolation_string/$network_wifi_status}"
	local interpolated="${interpolated/$network_vpn_status_interpolation_string/$network_vpn_status}"
	echo "$interpolated"
}

update_tmux_option() {
	local option="$1"
	local option_value="$(get_tmux_option "$option")"
	local new_option_value="$(do_interpolation "$option_value")"
	set_tmux_option "$option" "$new_option_value"
}

main() {
	update_tmux_option "status-right"
	update_tmux_option "status-left"
}
main
