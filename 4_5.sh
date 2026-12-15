#!/bin/bash
touch koko.txt
mkdir -p ~/osproject/backup
cp koko.txt ~/osproject/backup/
rm -f koko.txt
cp  ~/osproject/backup/koko.txt ./ && echo SUCCESS || echo FAILED
