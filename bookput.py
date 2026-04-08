import json
import boto3
import os

dynamodb = boto3.resource("dynamodb")
table = dynamodb.Table(os.environ["TABLE_NAME"])

def lambda_handler(event, context):
    path_params = event.get("pathParameters") or {}
    item_id = path_params.get("id")

    if not item_id:
        return {
            "statusCode": 400,
            "headers": {"Content-Type": "application/json"},
            "body": json.dumps({"message": "id is required"})
        }

    body = json.loads(event.get("body") or "{}")
    title = body.get("title")

    if not title:
        return {
            "statusCode": 400,
            "headers": {"Content-Type": "application/json"},
            "body": json.dumps({"message": "title is required"})
        }

    resp = table.get_item(Key={"id": item_id})
    if "Item" not in resp:
        return {
            "statusCode": 404,
            "headers": {"Content-Type": "application/json"},
            "body": json.dumps({"message": "book not found"})
        }

    table.update_item(
        Key={"id": item_id},
        UpdateExpression="SET title = :t",
        ExpressionAttributeValues={":t": title}
    )

    return {
        "statusCode": 200,
        "headers": {"Content-Type": "application/json"},
        "body": json.dumps({"id": item_id, "title": title})
    }
