#!/bin/bash

# Check if the script is running as root
if [ "$EUID" -ne 0 ]; then
    echo "Please run this script as root or using sudo."
    exit 1
fi

# Create department groups
groupadd -f IT
groupadd -f HR
groupadd -f Finance
groupadd -f Marketing

# Create users and assign them to their groups

useradd -m -s /bin/bash -g IT it_admin
useradd -m -s /bin/bash -g IT it_dev

useradd -m -s /bin/bash -g HR hr_lead

useradd -m -s /bin/bash -g Finance finance_mgr

useradd -m -s /bin/bash -g Marketing mkt_specialist

# Display created users and groups
echo "Users and groups created successfully!"

id it_admin
id it_dev
id hr_lead
id finance_mgr
id mkt_specialist

echo "Setup completed."