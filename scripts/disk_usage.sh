#!/bin/bash

#get the disk usage stats of root filesystem using df
disk_stats=($(df -h / | awk 'NR==2'))

total_space=${disk_stats[1]}
used_space=${disk_stats[2]}
free_space=${disk_stats[3]}

echo "Total disk space: $total_space"
echo "Used disk space: $used_space"
echo "Free disk space: $free_space"

