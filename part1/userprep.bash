#! /bin/bash

# Check for sudo/root  as we are going to copy files to another user's home 
if [[ "$UID" -ne 0 ]]; then
    echo "Error: Please run this script with sudo or as root."
    exit 1
fi
#check if directory exists and remove it
if [ -d user_dir  ]; then
   rm -rf user_dir
fi
if [ $? -ne 0 ]; then
    echo "Error: Failed to remove existing user_dir directory."
    exit 1
fi
# Create a directory for user files
mkdir user_dir
if [ $? -ne 0 ]; then
    echo "Error: Failed to  create user_dir directory."
    exit 2
fi
touch user_dir/{main,hello}.c user_dir/{main,hello}.h
if [ $? -ne 0 ]; then
    echo "Error: Failed to  create manin.c hello.c hello.h main.h files."
    exit 2
fi
tar -cvzf user_dir.tar.gz user_dir
if [ $? -ne 0 ]; then
    echo "Error: Failed to create user_dir.tar.gz."
    exit 3
fi
# Move the tar file  to the user's home directory
mv user_dir.tar.gz /home/user2/
if [ $? -ne 0 ]; then
    echo "Error: Failed to move user_dir.tar.gz to /home/user2/."
    exit 4
fi
cd /home/user2/
if [ $? -ne 0 ]; then
    echo "Error: Failed to change directory to /home/user2/."
    exit 5
fi
# Extract the tar file in user2's home directory
tar -xvzf user_dir.tar.gz
if [ $? -ne 0 ]; then
    echo "Error: Failed to extract user_dir.tar.gz."
    exit 6
fi

