# =========================
# outputs.tf
# =========================

output "hosted_zone_id" {
  description = "Route53 Hosted Zone ID"
  value       = aws_route53_zone.public_zone.zone_id
}

output "hosted_zone_name" {
  description = "Hosted Zone Name"
  value       = aws_route53_zone.public_zone.name
}

output "name_servers" {
  description = "Assigned Route53 Name Servers"
  value       = aws_route53_zone.public_zone.name_servers
}

