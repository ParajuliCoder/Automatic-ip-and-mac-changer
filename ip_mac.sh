#!/bin/bash
INTERFACE="eth0"
IP_RANGE="192.168.1."
generate_random_ip() {
    echo "${IP_RANGE}$((RANDOM % 254 + 1))"
}
#from here mac will change haha
change_mac() {
    sudo ifconfig "$INTERFACE" down
    sudo ifconfig "$INTERFACE" hw ether "$(macchanger -r | grep "New MAC" | awk '{print $3}')"
    sudo ifconfig "$INTERFACE" up
}
#from here ip change code
change_ip() {
    sudo ifconfig "$INTERFACE" down
    sudo ifconfig "$INTERFACE" inet $(generate_random_ip)
    sudo ifconfig "$INTERFACE" up
}
while true; do #i use while loop to do this 
    change_mac
    change_ip
    sleep 3 #this will change automatic in 3 second 
done