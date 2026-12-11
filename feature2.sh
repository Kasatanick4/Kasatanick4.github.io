#!/bin/bash
#Feature2 User input and verification by jasahnveer


 echo "Please enter your username: "
   read username

   echo "Please enter your password: "
   read -s password
   echo

   read -p "Do you want to verify your password? yes/no: " varify

case $varify in 
yes)
  echo "password verification is selected"
  ;;
  no)
  echo "password varification is not selected"
  ;;

  *)
  echo "Invalid selection. "
    ;;
   esac
  