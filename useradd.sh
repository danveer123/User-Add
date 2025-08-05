#!/bin/bash 
Author="Danveer Dagar"
echo "Script Developed By $Author"
#This script will add new user with sudo access
echo $0
read -p "Please enter user name: " user
if [ -z "$user" ]; then
	echo "No Input!! Exiting....."
	exit 1
fi

old_user=`grep "^$user" /etc/passwd | cut -d ':' -f 1`   #We get already exist user into an variable
#Check user is exist or not
if [ "$user" = "$old_user" ]; then
	echo -e "\033[0;31m $user is Exist!!!\033[0m "
	exit 1

else
        echo -e "\033[0;32m Adding user.....\033[0m"
	useradd $user
	cat /etc/passwd | tail -1 #Last entry of /etc/passwd
	read -sp "Plese enter password: " pass
	echo $pass | passwd --stdin $user &>/dev/null
	echo
	echo -e "\033[0;32mPassword set\033[0m"
fi
# Sudo access menu
echo -e "\nLet's add sudo power to the user"
PS3="Select an option (1-2): "
select option in \
    "Give sudo access" \
    "Skip sudo access"; do
    case $option in
        "Give sudo access")
            echo "$user ALL=(ALL) NOPASSWD: ALL" >> /etc/sudoers
            echo -e "\033[0;32mUser '$user' has been added to the sudoers\033[0m"
            break
            ;;
        "Skip sudo access")
            echo -e "\033[0;33mNo sudo access given to '$user'.\033[0m"
            break
            ;;
        *)
            echo "Invalid option. Please select 1 or 2."
            ;;
    esac
done
