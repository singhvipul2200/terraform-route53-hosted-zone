# =========================
# main.tf
# =========================

resource "aws_route53_zone" "public_zone" {
  name = var.hosted_zone_name

  comment = "Public Hosted Zone managed by Terraform"

  tags = {
    Name = var.hosted_zone_name
  }
}