variable "vpc_id" {
  description = "VPC ID for security groups"
  type        = string
}

variable "env_prefix" {
  description = "Environment prefix for tags"
  type        = string
}

variable "my_ip" {
  description = "Codespace egress IPv4 address in CIDR notation"
  type        = string
}
