#!/bin/bash
# Lab 3: Launch a free-tier web server
set -e
REGION="${AWS_REGION:-ap-south-1}"

# Latest Amazon Linux 2023 AMI (looked up, never hardcoded)
AMI=$(aws ssm get-parameter --region "$REGION" \
  --name /aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64 \
  --query 'Parameter.Value' --output text)

# Security group = virtual firewall. Only HTTP open to the world.
SG=$(aws ec2 create-security-group --region "$REGION" \
  --group-name lab-web-sg --description "lab web" \
  --query GroupId --output text)
aws ec2 authorize-security-group-ingress --region "$REGION" \
  --group-id "$SG" --protocol tcp --port 80 --cidr 0.0.0.0/0

# t2.micro / t3.micro is free-tier eligible depending on region
ID=$(aws ec2 run-instances --region "$REGION" --image-id "$AMI" \
  --instance-type t3.micro --security-group-ids "$SG" \
  --user-data file://user_data.sh \
  --tag-specifications 'ResourceType=instance,Tags=[{Key=Name,Value=aws-lab}]' \
  --query 'Instances[0].InstanceId' --output text)

echo "$ID" > .instance_id
echo "$SG" > .sg_id
aws ec2 wait instance-running --region "$REGION" --instance-ids "$ID"
IP=$(aws ec2 describe-instances --region "$REGION" --instance-ids "$ID" \
  --query 'Reservations[0].Instances[0].PublicIpAddress' --output text)
echo "Open http://$IP in your browser (wait ~1 minute for nginx)"
