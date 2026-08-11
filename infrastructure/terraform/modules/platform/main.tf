variable "name" { type = string }
variable "aws_region" { type = string }
variable "environment" { type = string }

# Placeholder resource demonstrates a clean module boundary.
# Replace/extend with VPC + EKS + IAM resources for the cloud deployment.
resource "aws_ssm_parameter" "platform_metadata" {
  name  = "/platform/${var.name}/${var.environment}/region"
  type  = "String"
  value = var.aws_region
}

output "name" {
  value = var.name
}
