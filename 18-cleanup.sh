#!/bin/bash

source_dir=$1
days=${2:-14}

R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

usage() {
	echo -e "${R} USAGE:: $0 [SOURCE_DIR] [DESTINATION_DIR] [days(Optional default to 14 days)]${N}"
	exit 1
}

if [ -z "$source_dir" ]; then
	echo "ERROR:: Missing Parameters"
	usage
fi

if [ ! -d "$source_dir" ]; then
	echo "Source Directory: $source_dir does not exist"
	exit 1
fi

echo "Scanning files older than $days in $source_dir"
files_to_delete=$(find $source_dir -name "*.log" -type f -mtime +$days)

if [ -z "$files_to_delete" ]; then
    echo "Log files are not found"
	exit 0
fi

while IFS= read -r line
do
    echo "Files to be deleted: $line"
	rm -f $line
	echo "Files deleted: $line"
done <<< $files_to_delete