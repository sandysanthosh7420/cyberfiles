#!/bin/bash
echo "Enter password length:"
read length
password=$(tr -dc 'A-Za-z0-9!@#$%^&*' < /dev/urandom | head -c "$length")
echo "Generated Password: $password"
