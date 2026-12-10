# TechNova Solutions - Linux Administration Project

## Project Overview
This project automates Linux system administration tasks for TechNova Solutions using Bash scripting.

## Project Features

### 1. Company Setup
- Creates the company directory structure.
- Organizes departments.
- Configures basic company resources.

### 2. User Management
- Creates department groups and users.
- Assigns users to their departments.
- Configures default passwords.
- Applies password expiration policies.

### 3. Permissions and Access Control
- Sets directory ownership.
- Configures file and directory permissions.
- Protects sensitive Finance files.
- Demonstrates Linux permissions.

### 4. File Searching and Backup
- Searches for files.
- Creates compressed backups.
- Stores backup files in the backup directory.

### 5. System Monitoring (Bonus)
- Displays system information.
- Shows date and time.
- Lists logged-in users.
- Displays running processes.
- Monitors disk usage.
- Displays company directory size.

## Project Structure

- Setup_company.sh
- Setup_users.sh
- permissions_setup.sh
- search_and_backup.sh
- system_monitoring.sh
- permissions_access_control/
- backup/
- README.md

## Requirements
- Linux operating system (Ubuntu recommended).
- Bash shell.
- Root or sudo privileges for administrative scripts.
- tar utility for compressed backups.

## How to Run

Clone the repository:

    git clone https://github.com/Wafaa-2007/Linux-project.git

Navigate to the project directory:

    cd Linux-project

Make scripts executable:

    chmod +x *.sh

Run the scripts individually:

    sudo ./Setup_company.sh

    sudo ./Setup_users.sh

    sudo ./permissions_setup.sh

    ./search_and_backup.sh

    ./system_monitoring.sh

## Technologies Used
- Linux
- Bash Scripting
- File Permissions
- User and Group Management
- Backup and Compression
- System Monitoring

## Team Project
TechNova Solutions - Linux Administration Project
