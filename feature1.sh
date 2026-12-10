
# Project Title: Password Checker
# Name: Nicholas Kasata
# Student Number: N01784674
#
# Feature 1: Checks that the password is at least 8 characters long.
if [[ ${#password} -lt 8 ]]; then

echo "Password must be at least 8 characters long."
exit 1

fi