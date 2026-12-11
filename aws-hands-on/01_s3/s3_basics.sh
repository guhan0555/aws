#!/bin/bash
# Lab 1: S3 basics with the AWS CLI
set -e
BUCKET="guhan-lab-$(date +%s)"      # bucket names must be globally unique
REGION="${AWS_REGION:-ap-south-1}"

echo "$BUCKET" > .bucket_name
aws s3api create-bucket --bucket "$BUCKET" --region "$REGION" \
  --create-bucket-configuration LocationConstraint="$REGION"

echo "hello from S3" > hello.txt
aws s3 cp hello.txt "s3://$BUCKET/hello.txt"
aws s3 ls "s3://$BUCKET/"

# Block public access stays ON (default). Share via a temporary link instead:
aws s3 presign "s3://$BUCKET/hello.txt" --expires-in 300

# Versioning: keeps old copies when you overwrite
aws s3api put-bucket-versioning --bucket "$BUCKET" \
  --versioning-configuration Status=Enabled
echo "Bucket ready: $BUCKET"
