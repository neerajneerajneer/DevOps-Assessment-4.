
output "target_group_arn" {
  description = "ARN of the ALB target group for ECS Fargate"
  value       = aws_lb_target_group.app.arn
}

output "alb_dns_name" {
  description = "Public DNS address of the Application Load Balancer"
  value       = aws_lb.main.dns_name
}
