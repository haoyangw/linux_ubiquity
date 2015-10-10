arch_get_kernel_flavour () {
	# Should we offer an amd64 kernel?
	if grep -q '^flags.*\blm\b' "$CPUINFO"; then
		echo 686-pae amd64 586
	# Should we offer a PAE kernel?
	elif grep -q '^flags.*\bpae\b' "$CPUINFO"; then
		echo 686-pae 586
	else
		echo 586
	fi
}

arch_check_usable_kernel () {
	local NAME="$1"

	set -- $2
	while [ $# -ge 1 ]; do
		case "$NAME" in
		    *-dbg)
			return 1
			;;
		    *-"$1" | *-"$1"-*)
			# Allow any other hyphenated suffix
			return 0
			;;
		esac
		shift
	done
	return 1
}

arch_get_kernel () {
	imgbase="linux-image"

	set -- $1
	while [ $# -ge 1 ]; do
		echo "$imgbase-$1"
		shift
	done
}
