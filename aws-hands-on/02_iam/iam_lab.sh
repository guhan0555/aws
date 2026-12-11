#!/bin/bash
# Lab 2: Least privilege. Create a user who can ONLY read your bucket.
set -e
BUCKET=$(cat ../01_s3/.bucket_name)
sed "s/BUCKET_NAME/$BUCKET/g" read_only_s3_policy.json > /tmp/policy.json

aws iam create-user --user-name reader-user
aws iam put-user-policy --user-name reader-user \
  --policy-name ReadOnlyBucket --policy-document file:///tmp/policy.json

echo "Test it: create an access key for reader-user, then try 's3 cp' (upload) and see AccessDenied."
echo "Seeing AccessDenied is the point of the lab."
