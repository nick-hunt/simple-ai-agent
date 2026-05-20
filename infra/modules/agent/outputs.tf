output "api_url" {
  description = "API endpoint URL"
  value       = "${aws_api_gateway_stage.api.invoke_url}/v1/chat"
}

output "api_key_id" {
  description = "API key ID (use to retrieve value via AWS console or CLI)"
  value       = aws_api_gateway_api_key.key.id
}

output "api_key_value" {
  description = "API key value"
  value       = aws_api_gateway_api_key.key.value
  sensitive   = true
}
