variable "aws_region" {
  description = "AWS region in which to create the SageMaker Studio domain."
  type        = string
}

variable "domain_name" {
  description = "Name for the SageMaker Studio domain and its execution role."
  type        = string
}

variable "user_profile_name" {
  description = "Name of the initial SageMaker Studio user profile."
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC hosting the SageMaker Studio domain."
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs in the VPC, preferably across multiple Availability Zones."
  type        = list(string)

  validation {
    condition     = length(var.private_subnet_ids) >= 2
    error_message = "Provide at least two private subnet IDs."
  }
}

variable "tags" {
  description = "Tags applied to supported SageMaker and IAM resources."
  type        = map(string)
  default     = {}
}
