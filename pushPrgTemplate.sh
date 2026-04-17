#!/bin/bash

if [ -f .env ]; then
    export $(grep -v '^#' .env | xargs)
else
    echo ".env file not found!"
    exit 1
fi

TEMPLATE="$CLONE_BASE/$ADMIN/pruefung-template-prg.git"

for i in {1..20}; do
    REPO="$CLONE_BASE/$ADMIN/lehrling$i-prg.git"
    TMP_DIR="./tmp/lehrling$i"

    echo "Repo lehrling$i"

    rm -rf $TMP_DIR

    git clone $TEMPLATE $TMP_DIR
    cd $TMP_DIR

    # wichtig: neuen Ziel-Repo setzen
    git remote remove origin
    git remote add origin $REPO

    git push -u origin main

    cd /
    rm -rf $TMP_DIR

done

echo "DONE!"
