variable "project_name" {
  description = "Short prefix used to name and tag project resources."
  type        = string
  default     = "mayuri-ha-web"
}

variable "environment" {
  description = "Environment tag."
  type        = string
  default     = "lab"
}

variable "aws_region" {
  description = "AWS region in which to deploy the infrastructure."
  type        = string
  default     = "ap-south-1"
}

variable "vpc_cidr" {
  description = "CIDR block for the project VPC."
  type        = string
  default     = "10.20.0.0/16"
}

variable "instance_type" {
  description = "EC2 instance type for the web tier."
  type        = string
  default     = "t3.micro"
}

variable "desired_capacity" {
  description = "Desired number of EC2 instances."
  type        = number
  default     = 2

  validation {
    condition = (
      var.desired_capacity >= var.min_size &&
      var.desired_capacity <= var.max_size
    )
    error_message = "desired_capacity must be between min_size and max_size."
  }
}

variable "min_size" {
  description = "Minimum number of EC2 instances in the Auto Scaling Group."
  type        = number
  default     = 2

  validation {
    condition     = var.min_size >= 2
    error_message = "min_size must be at least 2 for this two-AZ demonstration."
  }
}

variable "max_size" {
  description = "Maximum number of EC2 instances in the Auto Scaling Group."
  type        = number
  default     = 4

  validation {
    condition     = var.max_size >= var.min_size
    error_message = "max_size must be greater than or equal to min_size."
  }
}

variable "enable_nat_gateway" {
  description = "Create NAT gateway resources so private instances can reach package repositories."
  type        = bool
  default     = true
}

variable "nat_gateway_per_az" {
  description = "Create one NAT gateway per AZ instead of sharing one NAT gateway. Higher cost, better AZ isolation."
  type        = bool
  default     = false
}

variable "allowed_http_cidr" {
  description = "IPv4 CIDR allowed to reach the public ALB over HTTP. Restrict this where possible."
  type        = string
  default     = "0.0.0.0/0"
}
