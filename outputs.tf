
output "backend_public_ip" {
  value = aws_instance.backend.public_ip
}

output "backend_api_url" {
  value = "http://${aws_instance.backend.public_ip}:5000"
}

output "database_endpoint" {
  value     = aws_db_instance.deskflow.endpoint
  sensitive = true
}
