# Linux Practice Exercises

## Exercise 1: Navigation
```bash
# Navigate to home directory
cd ~

# Print current directory
pwd

# List all files including hidden
ls -la

# Go to /etc directory and list config files
cd /etc
ls *.conf
```

## Exercise 2: File & Directory Operations
```bash
# Create a project structure
mkdir -p myproject/{src,tests,docs}

# Create files
touch myproject/src/main.py
touch myproject/tests/test_main.py
touch myproject/docs/notes.txt

# Write to a file
echo "Hello DevOps!" > myproject/docs/notes.txt

# Copy a file
cp myproject/src/main.py myproject/src/main_backup.py

# Move/rename
mv myproject/docs/notes.txt myproject/docs/README.txt

# View file
cat myproject/docs/README.txt
```

## Exercise 3: Permissions
```bash
# Create a script
echo '#!/bin/bash' > myscript.sh
echo 'echo "Running..."' >> myscript.sh

# Make it executable
chmod +x myscript.sh

# Check permissions
ls -l myscript.sh

# Run it
./myscript.sh
```

## Exercise 4: Piping & Grep
```bash
# Find all .log files in /var/log
find /var/log -name "*.log" -type f

# Count lines in a file
wc -l /etc/passwd

# Search for a pattern
grep "root" /etc/passwd

# Pipe commands together
cat /etc/passwd | grep "/bin/bash" | wc -l

# Sort and find unique entries
cat data.txt | sort | uniq -c | sort -rn
```

## Exercise 5: Process Management
```bash
# View all running processes
ps aux

# Find a specific process
ps aux | grep "nginx"

# View system resources
top -b -n 1 | head -20

# Check disk space
df -h

# Check memory
free -m
```

## Exercise 6: Networking
```bash
# Test connectivity
ping -c 4 google.com

# Check open ports
ss -tulnp

# Download a file
wget https://example.com/file.txt

# Make HTTP request
curl -I https://httpbin.org/get
```
