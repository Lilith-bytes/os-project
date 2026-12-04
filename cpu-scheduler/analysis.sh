#!/bin/bash

echo "CPU Scheduling Performance Analysis"

if [ ! -s data/processes.txt ]
then
    echo "No processes found"
    exit 1
fi

count=0
total_bt=0
total_at=0

while read pid at bt priority
do
    count=$((count + 1))
    total_bt=$((total_bt + bt))
    total_at=$((total_at + at))
done < data/processes.txt

avg_bt=$(awk "BEGIN {printf \"%.2f\", $total_bt / $count}")
avg_at=$(awk "BEGIN {printf \"%.2f\", $total_at / $count}")

echo ""
echo "Total Processes: $count"
echo "Total Burst Time: $total_bt"
echo "Average Burst Time: $avg_bt"
echo "Average Arrival Time: $avg_at"

# Run each algorithm and collect its averages
fcfs_out=$(bash fcfs.sh)
sjf_out=$(bash sjf.sh)
srtf_out=$(bash srtf.sh)

fcfs_wt=$(echo "$fcfs_out" | grep "Average Waiting Time" | awk '{print $NF}')
fcfs_tat=$(echo "$fcfs_out" | grep "Average Turnaround Time" | awk '{print $NF}')

sjf_wt=$(echo "$sjf_out" | grep "Average Waiting Time" | awk '{print $NF}')
sjf_tat=$(echo "$sjf_out" | grep "Average Turnaround Time" | awk '{print $NF}')

srtf_wt=$(echo "$srtf_out" | grep "Average Waiting Time" | awk '{print $NF}')
srtf_tat=$(echo "$srtf_out" | grep "Average Turnaround Time" | awk '{print $NF}')

echo ""
echo "Algorithm   Avg WT   Avg TAT"
echo "FCFS        $fcfs_wt     $fcfs_tat"
echo "SJF         $sjf_wt     $sjf_tat"
echo "SRTF        $srtf_wt     $srtf_tat"

# Find the best algorithm (lowest average waiting time)
best="FCFS"
best_wt=$fcfs_wt

if awk "BEGIN {exit !($sjf_wt < $best_wt)}"
then
    best="SJF"
    best_wt=$sjf_wt
fi

if awk "BEGIN {exit !($srtf_wt < $best_wt)}"
then
    best="SRTF"
    best_wt=$srtf_wt
fi

echo ""
echo "Best Algorithm (lowest average waiting time): $best"

# Save results
{
    echo "CPU Scheduling Results - $(date)"
    echo "Total Processes: $count"
    echo "Algorithm   Avg WT   Avg TAT"
    echo "FCFS        $fcfs_wt     $fcfs_tat"
    echo "SJF         $sjf_wt     $sjf_tat"
    echo "SRTF        $srtf_wt     $srtf_tat"
    echo "Best Algorithm: $best"
} > data/results.txt

echo "Results saved to data/results.txt"
