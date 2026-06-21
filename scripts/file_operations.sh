#!/bin/bash
# ============================================
# File & Directory Operations Demo
# DecodeLabs Internship - Project 1
# ============================================

echo "===== Linux File Operations Demo ====="
echo ""

# 1. Create directory structure
echo "[1] Creating directory structure..."
mkdir -p demo_project/{src,docs,tests,config}
echo "    Created: demo_project/src, docs, tests, config"

# 2. Create files
echo "[2] Creating files..."
touch demo_project/src/app.py
touch demo_project/src/utils.py
touch demo_project/docs/README.md
touch demo_project/config/settings.conf
echo "    Created multiple files in project"

# 3. Write content to files
echo "[3] Writing content to files..."
echo "print('Hello from DecodeLabs!')" > demo_project/src/app.py
echo "# Utility functions" > demo_project/src/utils.py
echo "APP_NAME=DecodeLabs" > demo_project/config/settings.conf
echo "PORT=8080" >> demo_project/config/settings.conf
echo "DEBUG=true" >> demo_project/config/settings.conf

# 4. Display file contents
echo "[4] Reading file contents..."
echo "    --- settings.conf ---"
cat demo_project/config/settings.conf

# 5. List all files recursively
echo ""
echo "[5] Listing all files (recursive)..."
ls -la demo_project/

# 6. Copy files
echo ""
echo "[6] Copying files..."
cp demo_project/src/app.py demo_project/src/app_backup.py
echo "    Copied app.py → app_backup.py"

# 7. Move/Rename files
echo "[7] Renaming files..."
mv demo_project/docs/README.md demo_project/docs/GUIDE.md
echo "    Renamed README.md → GUIDE.md"

# 8. File permissions
echo "[8] Setting permissions..."
chmod 755 demo_project/src/app.py
ls -l demo_project/src/app.py

# 9. Find files
echo ""
echo "[9] Finding all .py files..."
find demo_project -name "*.py" -type f

# 10. Count files
echo ""
echo "[10] Counting files in project..."
file_count=$(find demo_project -type f | wc -l)
echo "    Total files: $file_count"

# 11. Disk usage
echo ""
echo "[11] Directory size..."
du -sh demo_project/

# 12. Cleanup
echo ""
echo "[12] Cleaning up demo directory..."
rm -rf demo_project
echo "    Demo directory removed."

echo ""
echo "===== Demo Complete! ====="
