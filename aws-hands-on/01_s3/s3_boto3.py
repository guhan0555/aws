"""Lab 1b: same S3 work using Python (boto3)."""
import boto3

s3 = boto3.client("s3")
bucket = open(".bucket_name").read().strip()

s3.upload_file("hello.txt", bucket, "uploads/hello_py.txt")

resp = s3.list_objects_v2(Bucket=bucket)
for obj in resp.get("Contents", []):
    print(obj["Key"], obj["Size"], "bytes")

url = s3.generate_presigned_url(
    "get_object", Params={"Bucket": bucket, "Key": "uploads/hello_py.txt"}, ExpiresIn=300
)
print("Temp link:", url)
