# Simple AI Agent

A simple AI agent served via AWS API Gateway, built with Strands Agents and Claude Sonnet 4.6 on Bedrock.

## Architecture Decisions

| Decision | Choice |
|---|---|
| Agent library | Strands Agents |
| LLM | Claude Sonnet 4.6 via AWS Bedrock |
| Runtime | Python 3.12 Lambda |
| Packaging | zip + uv bundled dependencies |
| Serving | API Gateway REST API |
| Auth | API key + usage plan |
| Timeout / Memory | 28s / 512MB |
| API contract | `POST /v1/chat` `{"message": "..."}` → `{"response": "..."}` |
| IaC | Terraform |
| Terraform state | S3 + DynamoDB |
| Region | ap-southeast-2 |

## Project Structure

```
/
├── infra/                  # Terraform
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── modules/
│       └── agent/          # Lambda + API Gateway module
├── agent/                  # Python Lambda source
│   ├── handler.py
│   └── pyproject.toml
├── frontend/               # future
└── backend/                # future additional services
```

## Setup

First-time setup (in order):

1. **Configure your `.env`** — copy the example and fill in values:
   ```bash
   cp .env.example .env
   ```
   Edit `.env` with your S3 bucket name, DynamoDB table name, and Bedrock model ID (check the Bedrock console for availability in ap-southeast-2).

2. **Bootstrap Terraform state** — run once to create the S3 bucket and DynamoDB lock table:
   ```bash
   source .env
   cd infra/bootstrap
   terraform init
   terraform apply -var="state_bucket_name=$TF_BACKEND_BUCKET" -var="lock_table_name=$TF_BACKEND_DYNAMODB_TABLE"
   ```

3. **Lock dependencies** — generate the uv lockfile:
   ```bash
   cd agent
   uv lock
   ```

4. **Deploy**:
   ```bash
   source .env
   cd infra
   terraform init -backend-config="bucket=$TF_BACKEND_BUCKET" -backend-config="dynamodb_table=$TF_BACKEND_DYNAMODB_TABLE"
   terraform apply
   ```
   `TF_VAR_bedrock_model_id` is picked up automatically from the environment.

5. **Retrieve the API URL and key** — append to `.env`:
   ```bash
   echo "API_URL=$(terraform output -raw api_url)" >> ../.env
   echo "API_KEY=$(terraform output -raw api_key_value)" >> ../.env
   ```
   Then reload:
   ```bash
   source ../.env
   ```

6. **Test**:
   ```bash
   curl -s -X POST "$API_URL" \
     -H "x-api-key: $API_KEY" \
     -H "Content-Type: application/json" \
     -d '{"message": "Hello"}' | jq .
   ```

## Notes

- Lambda authenticates to Bedrock via IAM execution role (`bedrock:InvokeModel`) — no API keys needed.
- Verify Claude Sonnet 4.6 is available in `ap-southeast-2` on Bedrock. If not, use a cross-region inference profile with the `ap.` model ID prefix.
- The Terraform S3 + DynamoDB state backend must be bootstrapped before first `terraform apply`.
- Agent has no tools in the initial implementation; tools will be added in a later stage.
- Response is synchronous; 28s timeout is just under API Gateway's 29s hard limit.
