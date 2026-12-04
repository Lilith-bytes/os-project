
#!/bin/bash

while true
do
    echo ""
    echo "=============================="
    echo " CPU SCHEDULING AND PERFORMANCE"
    echo "     ANALYSIS SIMULATOR"
    echo "=============================="
    echo "1. Process Management"
    echo "2. FCFS Scheduling"
    echo "3. SJF Scheduling"
    echo "4. SRTF Scheduling"
    echo "5. Performance Analysis"
    echo "6. Exit"

    read -p "Enter your choice: " choice

    case $choice in
        1)
            bash process.sh
            ;;
        2)
            bash fcfs.sh
            ;;
        3)
            bash sjf.sh
            ;;
        4)
            bash srtf.sh
            ;;
        5)
            bash analysis.sh
            ;;
        6)
            echo "Thank you!"
            break
            ;;
        *)
            echo "Invalid choice!"
            ;;
    esac
done

