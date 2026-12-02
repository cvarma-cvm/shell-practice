#!/bin/bash

USERID=$(id -u)

if [ $USERID -ne 0 ]
then
    echo "ERROOR::: Please run script with root access."
else
    echo "The script is running with root access."
    #exit2
fi

#dnf install mysddddql -y
