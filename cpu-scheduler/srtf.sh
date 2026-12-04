#!/bin/bash

echo "SRTF Scheduling"

if [ ! -s data/processes.txt ]
then
    echo "No processes found"
    exit 1
fi

count=0

while read pid at bt priority
do
    id[$count]=$pid
    arrival[$count]=$at
    burst[$count]=$bt
    remaining[$count]=$bt
    count=$((count + 1))
done < data/processes.txt

completed=0
total_wt=0
total_tat=0
g=0
last=-2

echo "PID  AT  BT  CT  TAT  WT"

for ((time=0; completed<count; time++))
do
    shortest=-1

    for ((i=0; i<count; i++))
    do
        if [ ${arrival[$i]} -le $time ] && [ ${remaining[$i]} -gt 0 ]
        then
            if [ $shortest -eq -1 ]
            then
                shortest=$i
            elif [ ${remaining[$i]} -lt ${remaining[$shortest]} ]
            then
                shortest=$i
            fi
        fi
    done

    # Gantt chart: start a new block whenever the running process changes
    if [ $shortest -ne $last ]
    then
        if [ $g -gt 0 ]
        then
            g_end[$((g - 1))]=$time
        fi

        if [ $shortest -eq -1 ]
        then
            g_label[$g]="IDLE"
        else
            g_label[$g]="P${id[$shortest]}"
        fi

        g_start[$g]=$time
        g=$((g + 1))
        last=$shortest
    fi

    if [ $shortest -ne -1 ]
    then
        remaining[$shortest]=$((remaining[$shortest] - 1))

        if [ ${remaining[$shortest]} -eq 0 ]
        then
            ct=$((time + 1))
            tat=$((ct - arrival[$shortest]))
            wt=$((tat - burst[$shortest]))

            total_wt=$((total_wt + wt))
            total_tat=$((total_tat + tat))
            completed=$((completed + 1))

            echo "${id[$shortest]}   ${arrival[$shortest]}   ${burst[$shortest]}   $ct   $tat   $wt"
        fi
    fi
done

g_end[$((g - 1))]=$time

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
