#!/bin/bash

echo "SJF Scheduling"

if [ ! -s data/processes.txt ]
then
    echo "No processes found"
    exit 1
fi

cp data/processes.txt data/temp.txt

time=0
total_wt=0
total_tat=0
count=0
g=0
idle_start=-1

echo "PID  AT  BT  CT  TAT  WT"

while [ -s data/temp.txt ]
do
    selected=""
    shortest=999999

    while read pid at bt priority
    do
        if [ "$at" -le "$time" ] && [ "$bt" -lt "$shortest" ]
        then
            shortest=$bt
            selected="$pid $at $bt $priority"
        fi
    done < data/temp.txt

    if [ -z "$selected" ]
    then
        if [ $idle_start -eq -1 ]
        then
            idle_start=$time
        fi
        time=$((time + 1))
    else
        read pid at bt priority <<< "$selected"

        if [ $idle_start -ne -1 ]
        then
            g_label[$g]="IDLE"
            g_start[$g]=$idle_start
            g_end[$g]=$time
            g=$((g + 1))
            idle_start=-1
        fi

        g_label[$g]="P$pid"
        g_start[$g]=$time

        time=$((time + bt))

        g_end[$g]=$time
        g=$((g + 1))

        ct=$time
        tat=$((ct - at))
        wt=$((tat - bt))

        total_wt=$((total_wt + wt))
        total_tat=$((total_tat + tat))
        count=$((count + 1))

        echo "$pid   $at   $bt   $ct   $tat   $wt"

        grep -v "^$pid " data/temp.txt > data/temp2.txt
        mv data/temp2.txt data/temp.txt
    fi
done

rm -f data/temp.txt data/temp2.txt

echo ""
echo "Gantt Chart:"

bar="|"
line=""

for ((i=0; i<g; i++))
do
    bar="$bar$(printf '%-7s' "${g_label[$i]}")|"
    line="$line$(printf '%-8s' "${g_start[$i]}")"
done

line="$line${g_end[$((g - 1))]}"

echo "$bar"
echo "$line"
echo ""

if [ $count -gt 0 ]
then
    avg_wt=$(awk "BEGIN {printf \"%.2f\", $total_wt / $count}")
    avg_tat=$(awk "BEGIN {printf \"%.2f\", $total_tat / $count}")

    echo "Average Waiting Time: $avg_wt"
    echo "Average Turnaround Time: $avg_tat"
fi
