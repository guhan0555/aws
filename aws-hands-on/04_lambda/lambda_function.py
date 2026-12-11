import json


def lambda_handler(event, context):
    """Tiny API: returns a greeting. Pass ?name=Guhan in the URL."""
    params = event.get("queryStringParameters") or {}
    name = params.get("name", "world")
    return {
        "statusCode": 200,
        "headers": {"Content-Type": "application/json"},
        "body": json.dumps({"message": f"Hello, {name}!"}),
    }
