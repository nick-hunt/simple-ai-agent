variable "region" {
  description = "AWS region"
  type        = string
  default     = "ap-southeast-2"
}

variable "name" {
  description = "Name prefix for all resources"
  type        = string
  default     = "simple-ai-agent"
}

variable "bedrock_model_id" {
  description = "Bedrock model ID for Claude Sonnet 4.6. Check the Bedrock console for the exact ID in ap-southeast-2. If unavailable natively, use a cross-region inference profile (e.g. ap.anthropic.claude-sonnet-4-6-YYYYMMDD-v1:0)."
  type        = string
}
