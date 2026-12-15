#!/bin/bash
cd ~/Download 
mkdir -p Reports

find ~/ -name "screen*.png"
grep "Chapter" test.txt
head -n 7 test.txt
sort test.txt
tail -n 7 test.txt
sort test.txt | uniq
wc test.txt >> Reports/report.txt     # lines, words, bytes
find . -name "*.txt" | wc -l >> Reports/report.txt
grep "Chapter" ./*.txt | wc -l
