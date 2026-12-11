#!/bin/bash
echo "1. Connect VPN"
echo "2. Disconnect VPN"
echo "3. Show My IP"
echo "Enter your choice:"
read choice
case $choice in
1)
 echo "Connecting VPN..."
 sudo wg-quick up wg0
 ;;
2)
 echo "Disconnecting VPN..."
 sudo wg-quick down wg0
 ;;
3)
 echo "Your Public IP:"
 curl -s https://api.ipify.org
 echo
 ;;
*)
 echo "Invalid Choice"
 ;;
esac
