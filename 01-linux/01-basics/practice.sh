#!/bin/bash

# Basic commands
pwd
ls -la
whoami
date

# File operations
touch practice.txt
echo "Hello Linux" > practice.txt
cat practice.txt
cp practice.txt copy.txt
mv copy.txt renamed.txt
rm renamed.txt

# Viewing and searching files
head -2 app.log
tail -2 app.log
wc -l app.log
grep "ERROR" app.log

# System information
hostname
uname -a
df -h
du -sh .
find . -name "notes.md"
