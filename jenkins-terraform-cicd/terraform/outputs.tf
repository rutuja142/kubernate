output "s3_bucket_name" {
  description = "Name of the provisioned S3 bucket."
  value       = aws_s3_bucket.artifacts.bucket
}

output "s3_bucket_region" {
  description = "AWS region of the S3 bucket."
  value       = var.aws_region
}

output "s3_bucket_versioning_status" {
  description = "Configured S3 bucket versioning status."
  value       = aws_s3_bucket_versioning.artifacts.versioning_configuration[0].status
}
