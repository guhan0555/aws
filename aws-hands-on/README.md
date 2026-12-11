# AWS Hands-On Labs

Small, free-tier-friendly labs using the AWS CLI and Python (boto3).
Each lab ends with a real, working resource you can show.

| Lab | Service | What you build | Core concept |
|-----|---------|----------------|--------------|
| 0 | Account, IAM | Safe setup, billing alert, CLI | Never use root |
| 1 | S3 | Bucket, upload, presigned URL, versioning | Object storage |
| 2 | IAM | Read-only user, test AccessDenied | Least privilege |
| 3 | EC2 | nginx web server via user-data | Compute, security groups |
| 4 | Lambda | Serverless API with public URL | Serverless |
| 5 | DynamoDB | CRUD with boto3 | NoSQL, partition key |

## Run order
```bash
cat 00_setup/SETUP.md
cd 01_s3 && ./s3_basics.sh && python s3_boto3.py && cd ..
cd 02_iam && ./iam_lab.sh && cd ..
cd 03_ec2 && ./launch_ec2.sh && cd ..
cd 04_lambda && ./deploy_lambda.sh && cd ..
cd 05_dynamodb && python dynamodb_crud.py && cd ..
./cleanup.sh      # always run at the end
```

## Cost safety
Stay in the free tier, set a zero-spend budget, and run `cleanup.sh` after every session.
Never commit credentials.
