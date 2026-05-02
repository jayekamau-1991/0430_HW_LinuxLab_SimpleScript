#!/bin/bash
echo "Starting backup script..."
echo "---------------------------------"
date
echo "Run by user:"
whoami
echo "On machine:"
hostname
echo "---------------------------------"
echo "Current working directory:"
pwd
mkdir backup_folder
touch sample_file.txt
echo "This is my sample backup file." > sample_file.txt
cp sample_file.txt backup_folder/
echo "---------------------------------"
echo "Contents of backup_folder:"
ls -la backup_folder/
echo "---------------------------------"
echo "File contents:"
cat backup_folder/sample_file.txt
echo "---------------------------------"
echo "Line count:"
wc -l backup_folder/sample_file.txt
echo "---------------------------------"
echo "Backup folder size:"
du -sh backup_folder/
echo "---------------------------------"
echo "Searching for backup folder:"
find . -type d -name "backup_folder"
echo "---------------------------------"
echo "Backup complete!"