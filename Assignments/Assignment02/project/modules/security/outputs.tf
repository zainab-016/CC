output "nginx_sg_id" {
  description = "Security Group ID for Nginx"
  value       = aws_security_group.nginx_sg.id
}

output "backend_sg_id" {
  description = "Security Group ID for Apache backends"
  value       = aws_security_group.backend_sg.id
}
