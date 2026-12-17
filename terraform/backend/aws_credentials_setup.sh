#!/usr/bin/env bash

set -euo pipefail
umask 077

cd "$(dirname "${BASH_SOURCE[0]}")"

mkdir -p ~/.aws
chmod 700 ~/.aws

touch ~/.aws/credentials
chmod 600 ~/.aws/credentials

if grep -q '^\[hfulda\]$' ~/.aws/credentials; then
    echo "Profil hfulda existiert bereits."
    exit 0
fi

S3=$(terraform output -json s3)

ACCESS_KEY=$(echo "$S3" | jq -er '.access')
SECRET_KEY=$(echo "$S3" | jq -er '.secret')

cat >> ~/.aws/credentials <<EOF

[hfulda]
aws_access_key_id = $ACCESS_KEY
aws_secret_access_key = $SECRET_KEY
EOF

echo "S3-Credentials erfolgreich eingerichtet."
