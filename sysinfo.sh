#!/bin/bash


if [[ "$1" == "-h" || "$1" == "--help" ]]; then
    echo "System Information Tool"
    echo
    echo "This script displays current system information in a readable way via a menu."
    echo "Options include system info, disk usage, logged-in users, and current top processes."
    echo
    echo "Usage:"
    echo "  ./sysinfo.sh        Run the interactive menu"
    echo "  ./sysinfo.sh -h     Show this help message"
    exit 0
fi

while true; do
        echo "System Info Tool"
        echo "====================================="
        echo "Please select one of four options with your number keys."
        echo "1: Show System Info"
        echo "2: Show Disk Usage"
        echo "3: Show Current Users"
        echo "4: Show Top Processes"
        echo "5: Exit"
        echo

        read -p "Choose your option: " option
        echo 
   
    #System info option #1
    if [[ "$option" = 1 ]]; then
        echo "--- System Information ---"
        echo "OS Version: $(uname -o 2>/dev/null || echo 'N/A')"
        echo "Hostname: $(hostname)"
        echo "Kernel Version: $(uname -r)"
        echo "System Uptime: $(uptime -p)"
        echo "--------------------------"
    

    #Disk Usage option #2
    elif [[ "$option" = 2 ]]; then
        echo "--- Disk Usage ---"
        df -h
        echo "--------------------------"
    
    #Current Users Option #3
    elif [[ "$option" = 3 ]]; then
        echo "--- Current Users ---"
        who
        echo
        echo "--- Proccesses by Current Users ---"
        ps -u $(who | awk '{print $1'} | sort -u)
        echo "--------------------------"
    
    #Top 5 CPU Processes Option #4
    elif [[ "$option" = 4 ]]; then
        echo "----------- Top 5 CPU Processes -----------"
        printf "+------+--------+--------+----------------+\n"
        printf "| PID  | User   | CPU%%   | Command        |\n"
        printf "+------+--------+--------+----------------+\n"

        ps -eo pid,user,%cpu,comm --sort=-%cpu \
            | head -n 6 \
            | tail -n 5 \
            | awk '{printf "| %-4s | %-6s | %-6s | %-14s |\n", $1, $2, $3"%", $4}'

        printf "+------+--------+--------+----------------+\n"
    
    #Exit script w/o error code w/ option #5
    elif [[ "$option" = 5 ]]; then
        echo "Exiting..."
        exit 0
    
    #If option is not valid, end if/else and return to option selection.
    else
        echo "Invalid option selected. Try again."
        echo "--------------------------"
    fi

    #Return to options w/ Enter key and clear previous selection results.
    read -p "Press Enter to choose a different option."
    clear
done
