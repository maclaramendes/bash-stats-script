# Server Performance Stats

A simple Bash script to analyze basic Linux server performance metrics.

## Features

- Total CPU usage
- Memory usage (used vs free with percentage)
- Disk usage (used vs free with percentage)
- Top 5 processes by CPU usage
- Top 5 processes by memory usage
- OS version
- Uptime
- Load average
- Logged in users

## Requirements

- Linux
- Bash
- Common Linux utilities: `top`, `free`, `df`, `ps`, `awk`, `grep`

## Usage

```bash
chmod +x server-stats.sh
./server-stats.sh
