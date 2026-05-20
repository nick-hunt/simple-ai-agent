variable "name" {
  description = "Name prefix for all resources"
  type        = string
}

variable "bedrock_model_id" {
  description = "Bedrock model ID for the agent"
  type        = string
}

variable "region" {
  description = "AWS region"
  type        = string
}

variable "lambda_timeout" {
  description = "Lambda timeout in seconds (max 28 due to API Gateway 29s limit)"
  type        = number
  default     = 28
}

variable "lambda_memory_size" {
  description = "Lambda memory size in MB"
  type        = number
  default     = 512
}
