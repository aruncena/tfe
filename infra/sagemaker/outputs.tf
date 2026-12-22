output "domain_id" {
  description = "ID of the SageMaker Studio domain."
  value       = aws_sagemaker_domain.this.id
}

output "domain_arn" {
  description = "ARN of the SageMaker Studio domain."
  value       = aws_sagemaker_domain.this.arn
}

output "user_profile_arn" {
  description = "ARN of the initial SageMaker Studio user profile."
  value       = aws_sagemaker_user_profile.this.arn
}

output "execution_role_arn" {
  description = "ARN of the SageMaker execution role."
  value       = aws_iam_role.execution.arn
}
