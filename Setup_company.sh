#!/bin/bash

# Create main company directory
mkdir -p ~/TechNova

# Enter company directory
cd ~/TechNova || exit 1

# Create department directories
mkdir -p IT HR Finance Marketing

# Create files inside departments
touch IT/it_notes.txt
touch HR/hr_notes.txt
touch Finance/finance_records.txt
touch Marketing/marketing_plan.txt

# Copy file
cp IT/it_notes.txt IT/it_notes_backup.txt

# Create and move a temporary file
touch temporary_demo.txt
mv temporary_demo.txt Marketing/

# Rename file
mv Marketing/temporary_demo.txt Marketing/demo_renamed.txt

# Delete file
rm Marketing/demo_renamed.txt

# Display directory structure
tree ~/TechNova