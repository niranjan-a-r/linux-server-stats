#!/bin/bash

#extract the first line of /proc/stat 1 second apart and convert to array
cpu_now=($(cat /proc/stat | head -n 1))
sleep 1
cpu_after=($(cat /proc/stat | head -n 1))

#remove the word cpu from the arrays
cpu_now_values="${cpu_now[@]:1}"
cpu_after_values="${cpu_after[@]:1}"

#sum the values
cpu_now_sum=$(( ${cpu_now_values// /+} ))
cpu_after_sum=$(( ${cpu_after_values// /+} ))

#find the time spent by all cpu core in all states in (1 second)
cpu_delta=$(( cpu_after_sum-cpu_now_sum ))

#find the time spent by all cpu cores in idle state (in 1 second)
idle_delta=$(( cpu_after[4]-cpu_now[4] ))

#calculate percent of time cpu was not in idle state
cpu_usage=$(( 100*(cpu_delta-idle_delta)/cpu_delta ))

echo "CPU Usage (at the moment): "$cpu_usage"%"
