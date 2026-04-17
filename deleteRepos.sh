#!/bin/bash

if [ -f .env ]; then
    export $(grep -v '^#' .env | xargs)
else
    echo ".env file not found!"
    exit 1
fi

read -p "Wirklich alle REPOSITORIES löschen? (yes/no): " confirm

if [ "$confirm" != "yes" ]; then
  echo "Cancled."
  exit 0
fi

for i in {1..20}; do
  PRG_REPONAME="lehrling$i-prg"
  DB_REPONAME="lehrling$i-db"

  curl -s -X DELETE "$BASE_URL/repos/$ADMIN/$PRG_REPONAME" \
    -H "Authorization: token $TOKEN" \
    -H "Content-Type: application/json" \
    -d "{}"


  echo "$PRG_REPONAME done"

  curl -s -X DELETE "$BASE_URL/repos/$ADMIN/$DB_REPONAME" \
    -H "Authorization: token $TOKEN" \
    -H "Content-Type: application/json" \
    -d "{}"

  echo "$DB_REPONAME done"
done
