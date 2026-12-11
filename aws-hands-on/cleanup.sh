#!/bin/bash
# ALWAYS run this when you finish a session. Deletes lab resources.
REGION="${AWS_REGION:-ap-south-1}"

[ -f 03_ec2/.instance_id ] && {
  aws ec2 terminate-instances --region $REGION --instance-ids "$(cat 03_ec2/.instance_id)"
  aws ec2 wait instance-terminated --region $REGION --instance-ids "$(cat 03_ec2/.instance_id)"
  aws ec2 delete-security-group --region $REGION --group-id "$(cat 03_ec2/.sg_id)"
}

aws lambda delete-function-url-config --function-name hello-lab 2>/dev/null
aws lambda delete-function --function-name hello-lab 2>/dev/null
aws iam detach-role-policy --role-name lambda-lab-role \
  --policy-arn arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole 2>/dev/null
aws iam delete-role --role-name lambda-lab-role 2>/dev/null

aws iam delete-user-policy --user-name reader-user --policy-name ReadOnlyBucket 2>/dev/null
aws iam delete-user --user-name reader-user 2>/dev/null

aws dynamodb delete-table --table-name Students 2>/dev/null

[ -f 01_s3/.bucket_name ] && {
  B=$(cat 01_s3/.bucket_name)
  aws s3 rm "s3://$B" --recursive
  aws s3api delete-bucket --bucket "$B"
}
echo "Cleanup done. Double-check the console for leftovers."
