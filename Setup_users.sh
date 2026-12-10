
#!/bin/bash

# TechNova - User and Group Management

# Check if running as root
if [ "$EUID" -ne 0 ]; then
    echo "Please run this script using sudo."
    exit 1
fi

echo "Starting User and Group Setup..."

# 1. Create Department Groups
echo "Creating department groups..."

groupadd -f IT
groupadd -f HR
groupadd -f Finance
groupadd -f Marketing

# 2. Create Users and Assign Groups
create_user() {
    username=$1
    group=$2
    fullname=$3

    if id "$username" &>/dev/null; then
        echo "User $username already exists."
        usermod -g "$group" "$username"
    else
        useradd -m -s /bin/bash -g "$group" -c "$fullname" "$username"
        echo "$username:technova123" | chpasswd
        echo "User $username created."
    fi
}

create_user "it_admin" "IT" "IT Administrator"
create_user "it_dev" "IT" "IT Developer"
create_user "hr_lead" "HR" "HR Team Lead"
create_user "finance_mgr" "Finance" "Finance Manager"
create_user "mkt_specialist" "Marketing" "Marketing Specialist"

# 3. Set Password Expiry
echo "Setting password expiry..."

for username in it_admin it_dev hr_lead finance_mgr mkt_specialist
do
    chage -M 90 "$username"
done

# 4. Verify Users and Groups
echo ""
echo "Users Information:"

for username in it_admin it_dev hr_lead finance_mgr mkt_specialist
do
    id "$username"
done


echo "Department Groups:"

getent group IT
getent group HR
getent group Finance
getent group Marketing

echo "User and Group Setup Completed Successfully."