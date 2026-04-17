#!/bin/bash

if [ -f .env ]; then
    export $(grep -v '^#' .env | xargs)
else
    echo ".env file not found!"
    exit 1
fi

OUTPUT_FILE="zugangsdaten.txt"
> $OUTPUT_FILE

generate_password() {
    tr -dc A-Za-z0-9 </dev/urandom | head -c 12
}

for i in {1..20}; do
    USERNAME="lehrling$i"
    PASSWORD=$(generate_password)
    EMAIL="$USERNAME@llw.local"
    REPONAME="$USERNAME-repo"

    status=$(curl -sS -o /dev/null -w "%{http_code}" -X POST "$BASE_URL/admin/users" \
        -H "Authorization: token $TOKEN" \
        -H "Content-Type: application/json" \
        -d "{
            \"username\": \"$USERNAME\",
            \"password\": \"$PASSWORD\",
            \"email\": \"$EMAIL\",
	    \"must_change_password\": false,
	    \"allow_create_organization\": false
    }")

    if [[ "$status" = "201" ]]; then
        echo "$USERNAME done."
    else
        echo "error creating user ($status)"
    fi

    status=$(curl -sS -o /dev/null -w "%{http_code}" -X PATCH "$BASE_URL/admin/users/$USERNAME" \
   	-H "Authorization: token $TOKEN" \
    	-H "Content-Type: application/json" \
	-d "{\"allow_create_organization\": false, \"must_change_password\": false, \"restricted\": true, \"login_name\": \"$USERNAME\"}")


    if [[ "$status" = "200" ]]; then
        echo "$USERNAME settings done."
    else
        echo "error setting user permissions: ($status)"
    fi

    echo "$USERNAME | $PASSWORD | $GIT_BASE/$ADMIN/$REPONAME-prg | $GIT_BASE/$ADMIN/$REPONAME-db" >> $OUTPUT_FILE

done

echo "passwords in $OUTPUT_FILE"
