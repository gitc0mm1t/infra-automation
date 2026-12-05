variable "aws_region" {
  description = "AWS region where everything is created."
  type        = string
  default     = "us-west-2"
}

variable "project_name" {
  description = "Name prefix and value of the Project tag. Ansible filters instances by this tag."
  type        = string
  default     = "infra-automation"
}

variable "environment" {
  description = "Environment name (dev, staging, prod)."
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "CIDR block of the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block of the public subnet."
  type        = string
  default     = "10.0.1.0/24"
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.micro"
}

variable "instance_count" {
  description = "How many Docker hosts to create."
  type        = number
  default     = 2

  validation {
    condition     = var.instance_count >= 1 && var.instance_count <= 5
    error_message = "instance_count must be between 1 and 5 (protects the budget)."
  }
}

variable "ssh_public_key_path" {
  description = "Path to the SSH PUBLIC key that is uploaded to AWS."
  type        = string
  default     = "~/.ssh/infra-automation.pub"
}

variable "allowed_ssh_cidr" {
  description = "CIDR allowed to connect over SSH, for example 203.0.113.10/32 (your own IP)."
  type        = string

  validation {
    condition     = can(cidrnetmask(var.allowed_ssh_cidr))
    error_message = "allowed_ssh_cidr must be a valid CIDR such as 203.0.113.10/32."
  }
}
