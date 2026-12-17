#!/bin/bash

#Feature1 Main menu and help manu by jasahnveer

while true; do
read -p "Please select an option (login, logout, help): " signin
#UPDATE: add {,,} Allows uppercase and loercase input now 
case ${signin,,} in
login)
   echo "Login is selected"
   #Feature2 User input and verification by jasahnveer
   #UPDATE moved inside login so user 
   #can enter username and password after selecting login
   echo "Please enter your username: "
   read username

   echo "Please enter your password: "
   read  -s password
   echo

   read -p "Do you want to verify your password? yes/no: " varify
#UPDATE: add {,,} Allows uppercase and loercase input now 
case ${varify,,} in
yes)
  echo "password verification is selected"
#UPDATE: Added a variable to track password strength
  weak=0
   
#UPDATE: Moved password validation inside the yes option
#so password is only checked when you select yes  

# Project Title: Password Checker
# Name: Nicholas Kasata
# Student Number: N01784674
#
# Feature 1: Checks that the password is at least 8 characters long.

if [[ ${#password} -lt 8 ]]; then

echo "Password must be at least 8 characters long."
#UPDATE: Replaced exit 1 with weak=1
#Marks the password as weak if a check fails
 weak=1

fi


# Feature 2: Checks that the password includes all four required character types.
# - At least one uppercase letter, such as A or Z.
# - At least one lowercase letter, such as a or z.
# - At least one number, such as 0 or 9.
# - At least one allowed special character, such as !, @, or #.
# If a requirement is missing, the script displays a message explaining
# which character type is missing and stops checking the password.

if [[ ! "$password" =~ [A-Z] ]]; then
    echo "Password must contain at least one uppercase letter."
    #UPDATE: Removed exit 1 and replaced weak
    #Marks the password as weak if a check fails
    weak=1 
fi

if [[ ! "$password" =~ [a-z] ]]; then
    echo "Password must contain at least one lowercase letter."
    #UPDATE: Removed exit 1 and replaced weak
    #Marks the password as weak if a check fails
    weak=1
fi

if [[ ! "$password" =~ [0-9] ]]; then
    echo "Password must contain at least one number."
    #UPDATE: Removed exit 1 and replaced weak
    #Marks the password as weak if a check fails
    weak=1
fi

if [[ ! "$password" =~ [!/@/#/$/%/^/-/_/=/+/?/"<"/">"/,/./"&"/*/":"/";"/"'"/"|"/"("/")"/"{"/"}"/] ]]; then
echo "Password must contain at least one special character."
#UPDATE: Removed exit 1 and replaced weak
#Marks the password as weak if a check fails
    weak=1
fi
#UPDATE: Moved username and common password checking
#inside the yes option to run with password validation
#Feature: Is the password similar to username, or other common passwords
#Feature1 is pre-approved
# Prodject Title: Feature 1 by carter

lower_pass="${password,,}"
lower_user="${username,,}"

if [[ "$lower_pass" == *"$lower_user"* ]]; then
    echo "Password cannot contain the username."
    #UPDATE: Removed exit 1 and replaced weak
    #Marks the password as weak if a check fails
    weak=1
fi

if [[ "$password" == ["Pass@123"/"Admin@123"/"P@ssw0rd"/"1Password!"/"!Password123"] ]]; then
    echo "Password cannot be too simple."
    #UPDATE: Removed exit 1 and replaced weak
    #Marks the password as weak if a check fails
    weak=1
fi
#UPDATE: Added a message if password passes all reqirements
if [[ $weak -eq 0 ]]; then
echo "your password is already strong "
else
#UPDATE: Added a read so password is only 
#generated when you say yes
read -p "do you want to generate a strong password? yes/no: " generate
#UPDATE: add {,,} Allows uppercase and loercase input now 
if [[ "${generate,,}" == "yes" ]]; then
#Feature: Generate a proper password
#Feature2 is pre-approved
# Prodject Title: Feature 2 by carter

LOWER="abcdefghijklmnopqrstuvwxyz"
UPPER="ABCDEFGHIJKLMNOPQRSTUVWXYZ"
NUMBERS="0123456789"
SPECIAL="!@#$%^&*()-_=+[]{}<>?"
ALL="${LOWER}${UPPER}${NUMBERS}${SPECIAL}"

PASS=""
PASS+="${LOWER:RANDOM%${#LOWER}:1}"
PASS+="${UPPER:RANDOM%${#UPPER}:1}"
PASS+="${NUMBERS:RANDOM%${#NUMBERS}:1}"
PASS+="${SPECIAL:RANDOM%${#SPECIAL}:1}"

for (( i=0; i<8; i++ )); do
    PASS+="${ALL:RANDOM%${#ALL}:1}"
done

PASSWORD=$(echo "$PASS" | fold -w1 | shuf | tr -d '\n')

echo "Generated Password: $PASSWORD"
fi
fi
;;

  no)
  echo "password varification is not selected"
  ;;

  *)
  echo "Invalid selection. "
    ;;
  esac
   ;;



  logout)
  echo "logout is selected "
  break
  ;;

  help)
  while true; do
   echo "Help Menu"
   echo "1. about the program"
   echo "2. How to ues the progrm"
   echo "3. password requirements"
   echo "4. Exit help"

   read -p "Please select an option: " helpchoice

   case $helpchoice in
   1)
    echo "this checks if your password meets the strongth reqirements."
   ;;
   2)
    echo "step 1: Select login. "
    echo "Step 2: Enter your username."
    echo "Step 3: Enter your password."
    echo "Step 4: Select yes to verify your password."
    echo "Step 5: Review your password results."
    ;;
    3)
    echo "Password requirements: "
    echo "password at 8 characters long."
    echo "password at one uppercase letter."
    echo "password at one lowercase letter."
    echo "password at least one number."
    echo "password at least one special character."
    echo "must not contain common password."
    echo "must not contain parts of your username."
    ;;
    4)
     echo "Exiting help menu."
     break
     ;;
   *)
   echo "Invalid selection."
   ;;
   esac
   done
   ;;

   *)
    echo "Invalid selection. Please choose login, logout or help."
    ;;
    esac

    done






