#!/bin/bash
mkdir -p ~/MyProject
cd ~/MyProject
mkdir -p Documents Images Backup

echo "Hello" > Documents/file1.txt
echo "test" > Documents/file2.txt


cp Documents/file1.txt Backup/
mv Documents/file2.txt Images/
mv Documents/file1.txt Documents/newfile.txt

find ~/MyProject -type f -o -type d

rm -f Backup/file1.txt
find ~/MyProject -type f -o -type d
