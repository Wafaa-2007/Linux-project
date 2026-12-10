
#!/bin/bash

# TechNova - Permissions and Access Control

# Check if running as root
if [ "$EUID" -ne 0 ]; then
    echo "Please run this script using sudo."
    exit 1
fi

BASE_DIR="/opt/TechNova"

# Check if company directory exists
if [ ! -d "$BASE_DIR" ]; then
    echo "Company directory not found. Run Setup_company.sh first."
    exit 1
fi

echo "Setting department ownership..."

# 1. Change directory ownership
chown -R it_admin:IT "$BASE_DIR/IT"
chown -R hr_lead:HR "$BASE_DIR/HR"
chown -R finance_mgr:Finance "$BASE_DIR/Finance"
chown -R mkt_specialist:Marketing "$BASE_DIR/Marketing"

# 2. Set directory permissions
echo "Setting directory permissions..."

chmod 750 "$BASE_DIR"/IT
chmod 750 "$BASE_DIR"/HR
chmod 750 "$BASE_DIR"/Finance
chmod 750 "$BASE_DIR"/Marketing

# 3. Set regular file permissions
echo "Setting file permissions..."

find "$BASE_DIR" -type f -exec chmod 640 {} \;

# 4. Set backup files to read-only
find "$BASE_DIR" -type f -name "*backup*" -exec chmod 440 {} \;

# 5. Protect confidential salary file
echo "Protecting Finance salary file..."

chgrp Finance "$BASE_DIR/Finance/salaries.txt"
chown finance_mgr:Finance "$BASE_DIR/Finance/salaries.txt"
chmod 600 "$BASE_DIR/Finance/salaries.txt"

# 6. Demonstrate symbolic permissions
echo "Demonstrating symbolic permissions..."

chmod o+r "$BASE_DIR/Marketing/marketing_plan.txt"
chmod o-r "$BASE_DIR/Marketing/marketing_plan.txt"

# 7. Display permissions
echo "Checking directory permissions..."

ls -ld "$BASE_DIR"/IT
ls -ld "$BASE_DIR"/HR
ls -ld "$BASE_DIR"/Finance
ls -ld "$BASE_DIR"/Marketing

echo "Checking file permissions..."

ls -l "$BASE_DIR/Finance"
ls -l "$BASE_DIR/Marketing"

# 8. Test access permissions
echo "Testing user access..."

if sudo -u it_dev test -r "$BASE_DIR/IT/it_notes.txt"; then
    echo "PASS: IT user can read IT files."
else
    echo "FAIL: IT user cannot read IT files."
fi

if sudo -u hr_lead test -r "$BASE_DIR/IT/it_notes.txt"; then
    echo "FAIL: HR user can access IT files."
else
    echo "PASS: HR user cannot access IT files."
fi

if sudo -u finance_mgr test -r "$BASE_DIR/Finance/salaries.txt"; then
    echo "PASS: Finance Manager can read salaries."
else
    echo "FAIL: Finance Manager cannot read salaries."
fi

if sudo -u it_admin test -r "$BASE_DIR/Finance/salaries.txt"; then
    echo "FAIL: IT user can access salary file."
else
    echo "PASS: IT user cannot access salary file."
fi

echo "Permissions Setup Completed Successfully."
