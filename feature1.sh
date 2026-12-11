#!/bin/bash 
#Feature1 Main menu and help manu by jasahnveer


while true; do
read -p "Please select an option (login, logout, help): " signin

case $signin in 
login)
   echo "Login is selected"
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






