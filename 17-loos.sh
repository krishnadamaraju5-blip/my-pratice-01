#!/bin/bash

user_id=$(id -u)
logs_folder="/var/log/shell-scripting"
logs_file="${logs_folder}/${0}.log"

if [ $user_id -ne 0 ]; then
    echo "