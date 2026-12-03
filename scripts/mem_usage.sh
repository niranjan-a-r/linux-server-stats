#!/bin/bash

#extract the total memory and free memory from /proc/meminfo
totalmem_kb=$(awk 'NR==1' /proc/meminfo | awk '{print $2}')
freemem_kb=$(awk 'NR==2' /proc/meminfo | awk '{print $2}')

#convert to gb
totalmem_gb=$(echo "scale=2; $totalmem_kb/1048576" | bc)
freemem_gb=$(echo "scale=2; $freemem_kb/1048576" | bc)

usedmem_kb=$(( totalmem_kb-freemem_kb ))
usedmem_gb=$(echo "scale=2; $usedmem_kb/1048576" | bc)

mem_usage=$(( 100*(totalmem_kb-freemem_kb)/totalmem_kb ))

echo "Total Memory: $totalmem_gb GB"
echo "Free Memory: $freemem_gb GB"
echo "Used Memory: $usedmem_gb GB"
echo "Memory Usage: ${mem_usage}%"

