#!/bin/bash

# attendre que la batterie soit détectée
while ! upower -e | grep -q BAT; do
	sleep 2
done

BAT=$(upower -e | grep BAT | head -n1)

while true; do
	battery=$(upower -i "$BAT" | awk '/percentage/ {gsub(/%/,""); print $2}')
	if [ $battery -le 15 ]; then
		zenity --info --no-wrap --text="Low battery: ${battery}%" --title="Battery Warning" --width=200 --height=100 &
		if [ $battery -le 5 ]; then
			systemctl hibernate
		fi
		sleep 120
	else
		sleep 200
	fi
done


#tile -F -upower <------ a regarder
