terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

provider "aws" {
  region = "ap-southeast-2"
}

resource "random_id" "bucket_suffix" {
  byte_length = 4
}

resource "aws_s3_bucket" "artifacts" {
  bucket = "rutuja-jenkins-artifacts-${random_id.bucket_suffix.hex}"

  tags = {
    Name        = "Rutuja Jenkins Artifacts"
    Project     = "Jenkins CI-CD with Terraform on AWS"
    Owner       = "Rutuja Waghchoure"
    PRN         = "202301070180"
    Environment = "Learning"
  }
}

resource "aws_s3_bucket_versioning" "artifacts" {
  bucket = aws_s3_bucket.artifacts.id

  versioning_configuration {
    status = "Enabled"
  }
}

output "s3_bucket_name" {
  description = "Unique S3 bucket created for Jenkins project artifacts"
  value       = aws_s3_bucket.artifacts.bucket
}

output "aws_region" {
  description = "AWS region used by this configuration"
  value       = "ap-southeast-2"
}
