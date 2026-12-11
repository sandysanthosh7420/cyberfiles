#!/bin/bash
echo "Finding files larger than 100MB..."
find "$HOME" -type f -size +100M -print
echo "Do you want to delete these files? (yes/no)"
read choice
if [ "$choice" = "yes" ]; then
 find "$HOME" -type f -size +100M -ok rm {} \;
 echo "Files deleted successfully"
else
 echo "Deletion cancelled"
fi
