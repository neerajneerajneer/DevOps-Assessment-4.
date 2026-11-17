
variable "ecr_repository_url" {
  description = "ECR repository URL for the Flask Docker image"
  type        = string
}

variable "private_subnet_id" {
  description = "Private subnet ID for ECS Fargate"
  type        = string
}

variable "ecs_security_group_id" {
  description = "Security group ID for ECS tasks"
  type        = string
}

variable "target_group_arn" {
  description = "ALB target group ARN for the ECS service"
  type        = string
}
