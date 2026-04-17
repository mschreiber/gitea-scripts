#!/bin/bash

if [ -f .env ]; then
    export $(grep -v '^#' .env | xargs)
else
    echo ".env file not found!"
    exit 1
fi

for i in {1..20}; do
    REPO="lehrling$i-prg"

    status=$(curl -sS -o /dev/null -w "%{http_code}" -X PATCH \
      -H "Authorization: token $TOKEN" \
      -H "Content-Type: application/json" \
      "$BASE_URL/repos/$ADMIN/$REPO" \
      -d '{"archived": true}')

    if [[ "$status" = "200" ]]; then
        echo "$REPO done."
    else
        echo "error archiving repo $REPO $status)"
    fi

done

echo "Done."
