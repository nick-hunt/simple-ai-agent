output "api_url" {
  description = "API endpoint URL"
  value       = module.agent.api_url
}

output "api_key_id" {
  description = "API key ID"
  value       = module.agent.api_key_id
}

output "api_key_value" {
  description = "API key value (sensitive)"
  value       = module.agent.api_key_value
  sensitive   = true
}
