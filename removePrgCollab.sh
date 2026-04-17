#!/bin/bash

if [ -f .env ]; then
    set -a
    source .env
    set +a
else
    echo ".env file not found!"
    exit 1
fi

for i in {1..20}; do
  REPO="lehrling$i-prg"
  USER="lehrling$i"

  echo "Removing $USER from $REPO"

  curl -s -X DELETE "$BASE_URL/repos/$ADMIN/$REPO/collaborators/$USER" \
    -H "Authorization: token $TOKEN"

  echo "done"

done
