#!/bin/bash

if [ -f .env ]; then
    export $(grep -v '^#' .env | xargs)
else
    echo ".env file not found!"
    exit 1
fi

for i in {1..20}; do
    USERNAME="lehrling$i"
    PRG_REPONAME="$USERNAME-prg"
    DB_REPONAME="$USERNAME-db"


    # Programming repo
    status=$(curl -sS -o /dev/null -w "%{http_code}" -X POST "$BASE_URL/admin/users/$ADMIN/repos" \
        -H "Authorization: token $TOKEN" \
        -H "Content-Type: application/json" \
        -d "{
            \"name\": \"$PRG_REPONAME\",
            \"private\": true
        }")

    if [[ "$status" = "201" ]]; then
        echo "$PRG_REPONAME done."
    else 
	echo "error creating repo $PRG_REPONAME $status)"
    fi

    # DB Repo
    status=$(curl -sS -o /dev/null -w "%{http_code}" -X POST "$BASE_URL/admin/users/$ADMIN/repos" \
        -H "Authorization: token $TOKEN" \
        -H "Content-Type: application/json" \
        -d "{
            \"name\": \"$DB_REPONAME\",
            \"private\": true
        }")

    if [[ "$status" = "201" ]]; then
        echo "$DB_REPONAME done."
    else
        echo "error creating db repo $DB_REPONAME $status)"
    fi

    # Collaborator Programming Repo
    status=$(curl -sS -o /dev/null -w "%{http_code}" -X PUT "$BASE_URL/repos/$ADMIN/$PRG_REPONAME/collaborators/$USERNAME" \
        -H "Authorization: token $TOKEN" \
        -H "Content-Type: application/json" \
        -d "{
            \"permission\": \"write\"
        }")

    if [[ "$status" = "204" ]]; then
	echo "Repo settings done."
    else
        echo "error setting prg repo permissions $PRG_REPONAME $status)"
    fi
    
    # Collaborator DB Repo
    status=$(curl -sS -o /dev/null -w "%{http_code}" -X PUT "$BASE_URL/repos/$ADMIN/$DB_REPONAME/collaborators/$USERNAME" \
        -H "Authorization: token $TOKEN" \
        -H "Content-Type: application/json" \
        -d "{
            \"permission\": \"write\"
        }")

    if [[ "$status" = "204" ]]; then
        echo "Repo settings done."
    else
        echo "error setting db repo permissions $DB_REPONAME $status)"
    fi

done

echo "Done."
