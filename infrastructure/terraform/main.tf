terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# Portfolio scaffold: the cluster is represented as a module boundary.
# Replace this with terraform-aws-modules/eks/aws when deploying to AWS.
module "platform" {
  source = "./modules/platform"

  name        = var.cluster_name
  aws_region  = var.aws_region
  environment = var.environment
}
