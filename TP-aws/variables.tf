variable "aws_region" {
  description = "AWS region used for the deployment"
  type        = string
  default     = "us-east-1"
}

variable "aws_profile" {
  description = "Optional AWS CLI profile name"
  type        = string
  default     = ""
}

variable "project_name" {
  description = "Prefix used for AWS resource names"
  type        = string
  default     = "atelier-demoapp"
}

variable "ec2_instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "allowed_ssh_cidr" {
  description = "CIDR block allowed to access the instance over SSH"
  type        = string
  default     = "0.0.0.0/0"
}

variable "app_repo_url" {
  description = "Git repository of the open source app to deploy"
  type        = string
  default     = "https://github.com/benc-uk/nodejs-demoapp.git"
}

variable "app_container_port" {
  description = "Internal port exposed by the application container"
  type        = number
  default     = 3000
}

variable "redis_image" {
  description = "Redis image used by the application for session storage"
  type        = string
  default     = "redis:7-alpine"
}

variable "s3_bucket_name_prefix" {
  description = "Prefix used for the S3 bucket name"
  type        = string
  default     = "atelier-demoapp-bucket"
}
