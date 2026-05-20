import json
import os

from strands import Agent
from strands.models import BedrockModel


def handler(event, context):
    try:
        body = json.loads(event.get("body") or "{}")
        message = body.get("message", "").strip()

        if not message:
            return {
                "statusCode": 400,
                "headers": {"Content-Type": "application/json"},
                "body": json.dumps({"error": "message is required"}),
            }

        model = BedrockModel(model_id=os.environ["BEDROCK_MODEL_ID"])
        agent = Agent(model=model)
        result = agent(message)

        return {
            "statusCode": 200,
            "headers": {"Content-Type": "application/json"},
            "body": json.dumps({"response": str(result)}),
        }
    except Exception as e:
        return {
            "statusCode": 500,
            "headers": {"Content-Type": "application/json"},
            "body": json.dumps({"error": str(e)}),
        }
