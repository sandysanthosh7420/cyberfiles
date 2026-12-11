#!/bin/bash

echo "===== FILE DOWNLOADER ====="

read -p "Enter file link: " url

if [ -z "$url" ]
then
    echo "Please enter a valid link!"
else
    wget "$url"

    if [ $? -eq 0 ]
    then
        echo "File downloaded successfully!"
    else
        echo "Download failed!"
    fi
fi
