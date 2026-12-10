
#!/bin/bash

# TechNova - File and Directory Management

# Check if running as root
if [ "$EUID" -ne 0 ]; then
    echo "Please run this script using sudo."
    exit 1
fi

# Main company directory
BASE_DIR="/opt/TechNova"

echo "Creating company directory..."

mkdir -p "$BASE_DIR"
cd "$BASE_DIR" || exit 1

# 1. Create department directories
echo "Creating department directories..."

mkdir -p IT HR Finance Marketing

# 2. Create IT files
echo "Creating department files..."

cat > IT/it_notes.txt <<EOF
TechNova IT Department - Network Configuration
Server IP: 192.168.1.100
Subnet: 255.255.255.0
Gateway: 192.168.1.1
DNS: 8.8.8.8
EOF

cat > IT/maintenance_log.txt <<EOF
TechNova IT Department - Server Maintenance Log

Last maintenance: 2026-12-01
Next scheduled: 2026-12-15
Status: All systems operational
EOF

# 3. Create HR files
cat > HR/hr_notes.txt <<EOF
TechNova HR Department - Employee Handbook

Welcome to TechNova Solutions!
This handbook contains important policies and procedures.
EOF

cat > HR/leave_policy.txt <<EOF
TechNova HR Department - Leave Policy
Annual leave: 21 days
Sick leave: 10 days
Maternity leave: 90 days
EOF

# 4. Create Finance files
cat > Finance/finance_records.txt <<EOF
TechNova Finance Department - Monthly Report
Month: November 2026
Revenue: \$150,000
Expenses: \$95,000
Profit: \$55,000
EOF

cat > Finance/salaries.txt <<EOF
CONFIDENTIAL - Employee Salary Information
This file contains sensitive salary data.
Access restricted to Finance Manager only.
EOF

# 5. Create Marketing file
cat > Marketing/marketing_plan.txt <<EOF
TechNova Marketing Department - Q1 Plan
Campaign: New Product Launch
Budget: \$25,000
Target Audience: Tech companies
Channels: Social Media, Email, Events
EOF

# 6. Copy files
echo "Copying files..."

cp IT/it_notes.txt IT/it_notes_backup.txt
cp Finance/finance_records.txt Finance/finance_records_backup.txt

# 7. Move a file
echo "Moving file..."

echo "Temporary file for demonstration" > temp_file.txt
mv temp_file.txt Marketing/

# 8. Rename file
echo "Renaming file..."

mv Marketing/temp_file.txt Marketing/demo_file.txt

# 9. Delete file
echo "Deleting file..."

rm Marketing/demo_file.txt

# 10. Display directory structure
echo "Final Directory Structure:"

if command -v tree &> /dev/null; then
    tree "$BASE_DIR"
else
    ls -R "$BASE_DIR"
fi

# 11. Display file details
echo "File Details:"

ls -lR "$BASE_DIR"

echo "File and Directory Setup Completed Successfully."
