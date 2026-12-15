#!/bin/bash
(
whoami
date
hostname
pwd
df -h
free -h
ps aux 
) > ~/osproject/system_report.txt
