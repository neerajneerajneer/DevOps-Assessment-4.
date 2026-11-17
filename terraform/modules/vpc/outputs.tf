
# VPC ID
output "vpc_id" {
  description = "ID of the DevOps VPC"
  value       = aws_vpc.main.id
}

# Public subnet ID
output "public_subnet_id" {
  description = "ID of the public subnet"
  value       = aws_subnet.public.id
}

# Private subnet ID
output "private_subnet_id" {
  description = "ID of the private subnet"
  value       = aws_subnet.private.id
}


# Second public subnet ID
output "public_subnet_2_id" {
  description = "ID of the second public subnet"
  value       = aws_subnet.public_2.id
}
