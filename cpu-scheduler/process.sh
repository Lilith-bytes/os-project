#!/bin/bash

echo "Process Management"
echo "1. Add Process"
echo "2. Display Processes"
echo "3. Exit"

read -p "Enter your choice: " choice

case $choice in
    1)
        echo "Add Process"
        mkdir -p data

        read -p "Enter Process ID: " pid

        if [[ ! "$pid" =~ ^[0-9]+$ ]]
        then
            echo "Invalid Process ID"
        elif [ -f data/processes.txt ] && grep -q "^$pid " data/processes.txt
        then
            echo "Process ID already exists"
        else
            read -p "Enter Arrival Time: " at
            read -p "Enter Burst Time: " bt
            read -p "Enter Priority: " priority

            if [[ "$at" =~ ^[0-9]+$ && "$bt" =~ ^[0-9]+$ && "$priority" =~ ^[0-9]+$ && "$bt" -gt 0 ]]
            then
                echo "$pid $at $bt $priority" >> data/processes.txt

                echo "Process ID: $pid"
                echo "Arrival Time: $at"
                echo "Burst Time: $bt"
                echo "Priority: $priority"
                echo "Process saved successfully!"
            else
                echo "Invalid process information"
            fi
        fi
        ;;

    2)
        echo "Saved Processes"
        echo "PID  Arrival  Burst  Priority"

        if [ -f data/processes.txt ]
        then
            if [ -s data/processes.txt ]
            then
                while read pid at bt priority
                do
                    echo "$pid     $at       $bt      $priority"
                done < data/processes.txt
            else
                echo "No processes found"
            fi
        else
            echo "Process file not found"
        fi
        ;;

    3)
        echo "Exit"
        ;;

    *)
        echo "Invalid choice"
        ;;
esac

