k#!/bin/bash

echo "============================================"
echo "   Nmap Interactive Scanner - Docker Lab    "
echo "============================================"

# Get target IP or hostname
read -p "Enter target IP or hostname (e.g. 172.20.0.11): " target

if [ -z "$target" ]; then
    echo "Error: Target cannot be empty!"
    exit 1
fi

echo ""
echo "🔧 Select scan type:"

options=(
    "1) Service Version Detection (-sV)"
    "2) Specific Ports"
    "3) All Ports (-p-)"
    "4) Aggressive Scan (-A)"
    "5) UDP Scan (-sU)"
    "6) OS Detection + Scripts (-sV -O -sC)"
    "7) Custom Options"
)

select opt in "${options[@]}"; do
    case $REPLY in
        1) flags="-sV" ;;
        2) 
            read -p "Enter ports (e.g. 80,443,1-1024): " ports
            flags="-p $ports"
            ;;
        3) flags="-p-" ;;
        4) flags="-A" ;;
        5) flags="-sU" ;;
        6) flags="-sV -O -sC" ;;
        7) 
            read -p "Enter custom nmap options: " custom
            flags="$custom"
            ;;
        *) echo "Invalid option!"; exit 1 ;;
    esac
    break
done

# Extra options
read -p "Extra options? (e.g. -T4 -v -Pn) [Enter for none]: " extra
if [ ! -z "$extra" ]; then
    flags="$flags $extra"
fi

echo ""
echo "Running:"
echo "nmap $flags $target"
echo "============================================"

# Execute nmap
nmap $flags $target

echo ""
echo "Scan finished!"






