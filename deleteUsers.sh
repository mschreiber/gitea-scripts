#!/bin/bash


if [ -f .env ]; then
    export $(grep -v '^#' .env | xargs)
else
    echo ".env file not found!"
    exit 1
fi

read -p "Wirklich alle USER löschen? (yes/no): " confirm

if [ "$confirm" != "yes" ]; then
  echo "Cancled."
  exit 0
fi

for i in {1..20}; do
  USER="lehrling$i"

  curl -s -X DELETE "$BASE_URL/$ADMIN/users/$USER" \
    -H "Authorization: token $TOKEN" \
    -H "Content-Type: application/json" \
    -d "{\"purge\": true}"

  echo "$USER done"
done
