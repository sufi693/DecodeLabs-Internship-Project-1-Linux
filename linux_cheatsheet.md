# Linux Command Cheatsheet

## Quick Reference Card

### Navigation
```bash
pwd                  # Where am I?
ls -la               # List all files with details
cd /path             # Go to path
cd ..                # Go up one level
cd ~                 # Go to home directory
```

### Create & Delete
```bash
mkdir dirname        # Create directory
mkdir -p a/b/c       # Create nested directories
touch file.txt       # Create empty file
rm file.txt          # Delete file
rm -rf dirname/      # Delete directory and contents
```

### Copy & Move
```bash
cp src dest          # Copy file
cp -r src/ dest/     # Copy directory
mv old new           # Move or rename
```

### View & Edit
```bash
cat file             # Display entire file
head -n 10 file      # First 10 lines
tail -n 10 file      # Last 10 lines
tail -f logfile      # Follow log in real-time
nano file            # Edit with nano
vim file             # Edit with vim
```

### Search & Filter
```bash
grep "text" file     # Search in file
grep -r "text" dir/  # Search recursively
find . -name "*.py"  # Find files by name
find . -size +10M    # Find files > 10MB
```

### Permissions
```bash
chmod 755 file       # rwxr-xr-x
chmod +x script.sh   # Make executable
chown user:group f   # Change owner
```

### Compression
```bash
tar -czf arch.tar.gz dir/   # Compress
tar -xzf arch.tar.gz        # Extract
zip -r arch.zip dir/         # Zip
unzip arch.zip               # Unzip
```

### Process Management
```bash
ps aux               # All processes
kill PID             # Stop process
kill -9 PID          # Force kill
bg / fg              # Background / foreground
```

### Disk & Memory
```bash
df -h                # Disk space
du -sh dir/          # Directory size
free -m              # Memory usage
```

### Networking
```bash
ping host            # Test connection
curl URL             # HTTP request
wget URL             # Download file
ss -tulnp            # Open ports
```

### Package Management (Ubuntu/Debian)
```bash
apt update           # Update package list
apt install pkg      # Install package
apt remove pkg       # Remove package
```

### Useful Shortcuts
```bash
Ctrl + C             # Cancel current command
Ctrl + Z             # Suspend process
Ctrl + R             # Search command history
Tab                  # Auto-complete
!!                   # Repeat last command
```
