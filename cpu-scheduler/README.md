# CPU Scheduling and Performance Analysis Simulator
This is a simple CPU Scheduling and Performance Analysis Simulator made using Bash scripting for an Operating Systems lab project.

# Features
- Add and display processes (duplicate PIDs are rejected)
- FCFS Scheduling with Gantt chart
- SJF Scheduling with Gantt chart
- SRTF Scheduling with Gantt chart
- Performance Analysis (compares all algorithms and saves to data/results.txt)

# Requirements
- Git Bash or Linux Terminal

# How to Run
Open the project folder in Git Bash and run:

bash main.sh

Then select an option from the menu.

# Files
- main.sh - Main menu
- process.sh - Process management
- fcfs.sh - FCFS algorithm
- sjf.sh - SJF algorithm
- srtf.sh - SRTF algorithm
- analysis.sh - Performance analysis (compares FCFS, SJF, SRTF)
- data/processes.txt - Stored processes
- data/results.txt - Saved analysis results
