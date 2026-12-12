#Feature: Is the password similar to username, or other common passwords
#Feature1 is pre-approved
# Prodject Title: Feature 1 by carter


lower_pass="${password,,}"
lower_user="${username,,}"

if [[ "$lower_pass" == *"$lower_user"* ]]; then
    echo "Password cannot contain the username."
    exit 1
fi

if [[ "$password" == ["Pass@123"/"Admin@123"/"P@ssw0rd"/"1Password!"/"!Password123"] ]]; then
    echo "Password cannot be too simple."
    exit 1
fi
