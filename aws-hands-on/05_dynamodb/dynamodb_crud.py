"""Lab 5: DynamoDB CRUD with boto3 (on-demand billing, free-tier friendly)."""
import boto3
from boto3.dynamodb.conditions import Key

ddb = boto3.resource("dynamodb")
TABLE = "Students"

# Create table (partition key = student_id)
table = ddb.create_table(
    TableName=TABLE,
    KeySchema=[{"AttributeName": "student_id", "KeyType": "HASH"}],
    AttributeDefinitions=[{"AttributeName": "student_id", "AttributeType": "S"}],
    BillingMode="PAY_PER_REQUEST",
)
table.wait_until_exists()

# Create
table.put_item(Item={"student_id": "S1", "name": "Arun", "cgpa": 8, "dept": "AI&DS"})
table.put_item(Item={"student_id": "S2", "name": "Bala", "cgpa": 7, "dept": "AI&DS"})

# Read
print(table.get_item(Key={"student_id": "S1"})["Item"])

# Update
table.update_item(
    Key={"student_id": "S2"},
    UpdateExpression="SET cgpa = :c",
    ExpressionAttributeValues={":c": 8},
)

# Scan (reads everything, avoid on big tables)
for item in table.scan()["Items"]:
    print(item)

# Delete
table.delete_item(Key={"student_id": "S1"})
