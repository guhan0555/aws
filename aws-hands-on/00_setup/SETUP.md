# Lab 0: Setup (do this once)

1. Create an AWS account (free tier, 12 months for new accounts).
2. **Billing alert first:** Billing -> Budgets -> Create budget -> Zero-spend budget. You get an email if you spend anything.
3. **Never use root for daily work.** IAM -> Users -> create `dev-user`, attach `AdministratorAccess` (for learning only), enable MFA.
4. Create an access key for `dev-user`, then run:
   ```bash
   aws configure          # key, secret, region (e.g. ap-south-1), output json
   aws sts get-caller-identity   # should print your account + user
   ```
5. Install boto3: `pip install boto3`

Never commit access keys to GitHub. `.gitignore` in this repo blocks common leaks.
