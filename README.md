# Project 1: Linux & Command Line Basics

## Overview
This project demonstrates proficiency in Linux fundamentals and command-line usage — the core foundation of every DevOps engineer.

## Goal
Learn and use basic Linux commands required in DevOps environments, including file/directory operations and system navigation.

## Linux Directory Structure

```
/                    → Root directory (top of filesystem)
├── /home            → User home directories
├── /etc             → System configuration files
├── /var             → Variable data (logs, databases)
│   └── /var/log     → System log files
├── /tmp             → Temporary files
├── /bin             → Essential user binaries (ls, cp, mv)
├── /sbin            → System binaries (admin commands)
├── /usr             → User programs and data
│   ├── /usr/bin     → User commands
│   └── /usr/local   → Locally installed software
├── /opt             → Optional/third-party software
├── /dev             → Device files
├── /proc            → Process information (virtual filesystem)
└── /root            → Root user's home directory
```

## Essential Linux Commands

### Navigation & File Operations

| Command | Description | Example |
|---------|-------------|---------|
| `pwd` | Print working directory | `pwd` → `/home/user` |
| `ls` | List directory contents | `ls -la` |
| `cd` | Change directory | `cd /var/log` |
| `mkdir` | Create directory | `mkdir -p project/src` |
| `rmdir` | Remove empty directory | `rmdir old_folder` |
| `touch` | Create empty file | `touch index.html` |
| `cp` | Copy files/directories | `cp -r src/ backup/` |
| `mv` | Move or rename | `mv old.txt new.txt` |
| `rm` | Remove files | `rm -rf temp/` |
| `cat` | Display file content | `cat config.yml` |
| `less` | View file page by page | `less /var/log/syslog` |
| `head` | Show first N lines | `head -20 file.txt` |
| `tail` | Show last N lines | `tail -f /var/log/syslog` |

### File Permissions

```
-rwxr-xr-x  →  Owner(rwx) Group(r-x) Others(r-x)

r = read (4)    w = write (2)    x = execute (1)
```

| Command | Description | Example |
|---------|-------------|---------|
| `chmod` | Change permissions | `chmod 755 script.sh` |
| `chown` | Change ownership | `chown user:group file` |

### Text Processing

| Command | Description | Example |
|---------|-------------|---------|
| `grep` | Search text patterns | `grep "error" log.txt` |
| `find` | Find files | `find / -name "*.conf"` |
| `wc` | Word/line count | `wc -l file.txt` |
| `sort` | Sort lines | `sort names.txt` |
| `uniq` | Remove duplicates | `sort file \| uniq` |
| `awk` | Text processing | `awk '{print $1}' file` |
| `sed` | Stream editor | `sed 's/old/new/g' file` |

### System & Process Management

| Command | Description | Example |
|---------|-------------|---------|
| `ps` | Running processes | `ps aux` |
| `top` | System monitor | `top` |
| `kill` | Terminate process | `kill -9 PID` |
| `df` | Disk space | `df -h` |
| `du` | Directory size | `du -sh /var/log` |
| `free` | Memory usage | `free -m` |
| `uname` | System info | `uname -a` |

### Networking

| Command | Description | Example |
|---------|-------------|---------|
| `ping` | Test connectivity | `ping google.com` |
| `curl` | HTTP requests | `curl -I https://api.com` |
| `wget` | Download files | `wget https://file.zip` |
| `ifconfig`/`ip` | Network config | `ip addr show` |
| `netstat`/`ss` | Network stats | `ss -tulnp` |

### Piping & Redirection

```bash
# Pipe: send output of one command to another
cat access.log | grep "404" | wc -l

# Redirect output to file
echo "Hello" > file.txt      # overwrite
echo "World" >> file.txt     # append

# Redirect errors
command 2> errors.log        # stderr to file
command > output.log 2>&1    # both stdout and stderr
```

## Project Structure
```
Project-1-Linux/
├── README.md                     # This documentation
├── scripts/
│   ├── file_operations.sh        # File & directory demo script
│   ├── system_info.sh            # System information script
│   └── log_analyzer.sh           # Log analysis with grep/awk
├── practice/
│   ├── exercises.md              # Practice exercises
│   └── sample_data.txt           # Sample data for practice
└── linux_cheatsheet.md           # Quick reference card
```

## Key Learnings
- Linux is the backbone of cloud infrastructure (90%+ servers run Linux)
- Command line provides faster and more powerful control than GUI
- Piping commands together creates powerful data processing pipelines
- File permissions are critical for security in multi-user environments
- Understanding directory structure helps navigate any Linux system

---
*DecodeLabs Internship | Batch 2026*
