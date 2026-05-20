provider "aws" {
  region = var.region
}

module "agent" {
  source = "./modules/agent"

  name             = var.name
  bedrock_model_id = var.bedrock_model_id
  region           = var.region
}
