#!/bin/bash
# Lab 4: Deploy a serverless function with a public URL
set -e
FN=hello-lab
ROLE=lambda-lab-role

cat > /tmp/trust.json << 'JSON'
{"Version":"2012-10-17","Statement":[{"Effect":"Allow",
 "Principal":{"Service":"lambda.amazonaws.com"},"Action":"sts:AssumeRole"}]}
JSON

aws iam create-role --role-name $ROLE --assume-role-policy-document file:///tmp/trust.json
aws iam attach-role-policy --role-name $ROLE \
  --policy-arn arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole
echo "Waiting for role to propagate..."; sleep 10

zip function.zip lambda_function.py
ROLE_ARN=$(aws iam get-role --role-name $ROLE --query Role.Arn --output text)

aws lambda create-function --function-name $FN --runtime python3.12 \
  --handler lambda_function.lambda_handler --role "$ROLE_ARN" \
  --zip-file fileb://function.zip

URL=$(aws lambda create-function-url-config --function-name $FN \
  --auth-type NONE --query FunctionUrl --output text)
aws lambda add-permission --function-name $FN --statement-id public-url \
  --action lambda:InvokeFunctionUrl --principal "*" --function-url-auth-type NONE

echo "Try: curl \"${URL}?name=Guhan\""
