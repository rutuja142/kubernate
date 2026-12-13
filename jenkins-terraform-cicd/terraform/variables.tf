variable "aws_region" {
  description = "AWS region in which to create the S3 bucket."
  type        = string
  default     = "ap-south-1"
}

variable "bucket_prefix" {
  description = "Lowercase, globally unique-friendly prefix for the S3 bucket."
  type        = string
  default     = "rutuja-jenkins-artifacts"
}
