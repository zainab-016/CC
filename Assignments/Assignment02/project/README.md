# Assignment 02: Multi-Tier Web Stack with Terraform and Nginx

## Architecture Overview
Internet (HTTPS 443 / HTTP 80 -> 301 Redirect)
       |
       v
[ AWS VPC (10.0.0.0/16) - ap-southeast-1 ]
 └── [ Public Subnet (10.0.10.0/24) - ap-southeast-1a ] (Route: 0.0.0.0/0 -> IGW)
      ├── Nginx Proxy (TLS, Caching, Rate Limiting, Custom Errors)
      ├── web-1 (Apache Primary - IMDSv2)
      ├── web-2 (Apache Primary - IMDSv2)
      └── web-3 (Apache Backup - IMDSv2)

## Prerequisites & Deployment
1. Configure AWS CLI (`ap-southeast-1`) and generate `~/.ssh/id_ed25519`.
2. Copy `terraform.tfvars.example` to `terraform.tfvars` with a unique `env_prefix`.
3. Run `terraform init`, `terraform validate`, `terraform plan`, and `terraform apply`.
4. Update `/etc/nginx/nginx.conf` upstream block with backend private IPs and restart Nginx.

## Modules & Security
- **Root VPC (`main.tf`)**: Provisions `aws_vpc.myapp_vpc` (`10.0.0.0/16`) and passes `vpc_id` and `default_route_table_id` to `modules/networking`.
- **Networking Module**: Creates public subnet, Internet Gateway, and default route (`0.0.0.0/0` -> IGW).
- **Security Module**: `nginx-sg` permits SSH (22) from Codespace `/32` and HTTP/HTTPS (80/443) from `0.0.0.0/0`; `backend-sg` permits SSH (22) from Codespace `/32` and HTTP (80) strictly from `nginx-sg`.
- **Webserver Module**: Provisions EC2 instances with IMDSv2 (`http_tokens = "required"`) and `templatefile()` User Data scripts.

## Failover & Single Points of Failure
Stopping `httpd` on `web-1` and `web-2` proves Nginx passive health checks (`max_fails=1 fail_timeout=5s`) route traffic to `web-3` (`backup`). However, having a single Nginx proxy and a single Availability Zone (`ap-southeast-1a`) remain single points of failure.

## Log Locations & Troubleshooting
- Nginx Access Log: `/var/log/nginx/access.log`
- Nginx Error Log: `/var/log/nginx/error.log`
- Backend Health Log: `/var/log/backend-health.log`
