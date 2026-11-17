# Security group for Application Load Balancer
resource "aws_security_group" "alb" {
  name        = "devops-alb-sg"
  description = "Security group for public ALB"
  vpc_id      = var.vpc_id

  tags = {
    Name = "devops-alb-sg"
  }
}

# Allow incoming HTTP traffic to ALB
resource "aws_vpc_security_group_ingress_rule" "alb_http" {
  security_group_id = aws_security_group.alb.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"
}

# Security group for ECS application
resource "aws_security_group" "ecs" {
  name        = "devops-ecs-sg"
  description = "Security group for Flask ECS tasks"
  vpc_id      = var.vpc_id

  tags = {
    Name = "devops-ecs-sg"
  }
}

# Only the ALB can reach the Flask application
resource "aws_vpc_security_group_ingress_rule" "ecs_http" {
  security_group_id            = aws_security_group.ecs.id
  referenced_security_group_id = aws_security_group.alb.id
  from_port                    = 5000
  to_port                      = 5000
  ip_protocol                  = "tcp"
}

# Allow ALB to communicate with ECS
resource "aws_vpc_security_group_egress_rule" "alb_to_ecs" {
  security_group_id            = aws_security_group.alb.id
  referenced_security_group_id = aws_security_group.ecs.id
  from_port                    = 5000
  to_port                      = 5000
  ip_protocol                  = "tcp"
}

# Allow ECS outbound connectivity
resource "aws_vpc_security_group_egress_rule" "ecs_outbound" {
  security_group_id = aws_security_group.ecs.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}



