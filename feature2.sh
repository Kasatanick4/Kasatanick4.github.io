# Feature 2: Checks that the password includes all four required character types.
# - At least one uppercase letter, such as A or Z.
# - At least one lowercase letter, such as a or z.
# - At least one number, such as 0 or 9.
# - At least one allowed special character, such as !, @, or #.
# If a requirement is missing, the script displays a message explaining
# which character type is missing and stops checking the password.

if [[ ! "$password" =~ [A-Z] ]]; then
    echo "Password must contain at least one uppercase letter."
    exit 1
fi

if [[ ! "$password" =~ [a-z] ]]; then
    echo "Password must contain at least one lowercase letter."
    exit 1
fi

if [[ ! "$password" =~ [0-9] ]]; then
    echo "Password must contain at least one number."
    exit 1
fi

if [[ ! "$password" =~ [!/@/#/$/%/^/-/_/=/+/?/"<"/">"/,/./"&"/*/":"/";"/"'"/"|"/"("/")"/"{"/"}"/] ]]; then
echo "Password must contain at least one special character."
exit 1
fi