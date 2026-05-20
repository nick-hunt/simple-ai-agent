terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    # bucket and dynamodb_table are passed via -backend-config at terraform init time
    key     = "simple-ai-agent/terraform.tfstate"
    region  = "ap-southeast-2"
    encrypt = true
  }
}
