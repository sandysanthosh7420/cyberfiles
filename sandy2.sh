#!/bin/bash
echo "1. Create New User"
echo "2. Delete User"
echo "3. List All Users"
echo "Enter your choice:"
read choice
case $choice in
1)
 echo "Enter username:"
 read username
 sudo useradd -m "$username"
 echo "User created successfully"
 ;;
2)
 echo "Enter username:"
 read username
 sudo userdel "$username"
 echo "User deleted successfully"
 ;;
3)
 echo "List of Users:"
 cut -d: -f1 /etc/passwd
 ;;
*)
 echo "Invalid Choice"
 ;;
esac
