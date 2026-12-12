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
