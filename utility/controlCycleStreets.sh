#!/bin/bash
# Script to control a CycleStreets routing daemon.
# Is is setup to be run via passwordless sudo.
usage()
{
    cat << EOF
SYNOPSIS
	$0 -h [command] [port]

OPTIONS
	-h Show this message

DESCRIPTION
	command
		One of: status|start|stop|restart
	port
		A port number from 8998 to 9010

	Provides wrapper to the systemctl command for use with passwordless sudo.
EOF
}

# http://wiki.bash-hackers.org/howto/getopts_tutorial
# An opening colon in the option-string switches to silent error reporting mode.
# Colons after letters indicate that those options take an argument e.g. m takes an email address.
while getopts "h" option ; do
    case ${option} in
        h) usage; exit ;;
    esac
done

# After getopts is done, shift all processed options away with
shift $((OPTIND-1))

# Check number of arguments
if [ "$#" -ne 2 ]; then
	echo "#	Exactly two arguments are required."
	exit 1
fi
command=$1
port=$2

# Check command
case ${command} in
	status)
	;;
	start)
	;;
	stop)
	;;
	restart)
	;;
	*)
		echo "#	Invalid command"
		exit 1
		;;
esac

# Check port
if ! [[ "${port}" =~ ^[0-9]+$ ]]; then
	echo "#	Port must be an integer."
	exit 1
fi
if [  "${port}" -lt 8998 -o "${port}" -gt 9010 ]; then
	echo "#	Port must be an integer the range 8998 to 9010."
	exit 1
fi


# Apply
sudo systemctl ${command} cyclestreets@${port}

# End of file
