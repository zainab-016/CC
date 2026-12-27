output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.web.id
}

output "public_ip" {
  description = "EC2 public IPv4 address"
  value       = aws_instance.web.public_ip
}

output "private_ip" {
  description = "EC2 private IPv4 address"
  value       = aws_instance.web.private_ip
}
