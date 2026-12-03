#!/bin/bash

top5_proc=$(ps -eo pid,comm,%cpu --sort=-%cpu | sed -n '3,7p;7q')

echo "Top 5 processes by CPU Usage"
echo $top5_proc

