#!/bin/bash
echo "Enter website name:"
read website
time=$(curl -o /dev/null -s -w "%{time_total}" --max-time 10 "https://$website")
if [ $? -eq 0 ]; then
 echo "Website is Online"
 echo "Response Time: $time seconds"
else
 echo "Website is Offline"
fi
