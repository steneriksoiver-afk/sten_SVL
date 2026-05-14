#!/bin/bash
if [ ! -f "results.txt" ]; then echo "results.txt puudub!"; exit 1; fi
printf "%-12s | %-10s | %-15s\n" "Kuu" "Kogus" "Maht (B)"
echo "---------------------------------------------"
awk -F ' | ' '{
    split($2, date, "-"); month = date[1]"-"date[2];
    count[month]++; size[month] += $6;
} END {
    for (m in count) printf "%-12s | %-10s | %-15s\n", m, count[m], size[m]
}' results.txt | sort