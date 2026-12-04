#!/bin/bash

echo "FCFS Scheduling"

if [ ! -f data/processes.txt ]
then
    echo "Process file not found"
    exit 1
fi

if [ ! -s data/processes.txt ]
then
    echo "No processes found"
    exit 1
fi

sort -n -k2 data/processes.txt > data/temp.txt

time=0
total_wt=0
total_tat=0
count=0
g=0

echo "PID  AT  BT  CT  TAT  WT"

while read pid at bt priority
do
    if [ $time -lt $at ]
    then
        g_label[$g]="IDLE"
        g_start[$g]=$time
        g_end[$g]=$at
        g=$((g + 1))
        time=$at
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

done < data/temp.txt

rm data/temp.txt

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
