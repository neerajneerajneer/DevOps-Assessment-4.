
resource "aws_ecr_repository" "app" {
  name                 = "devops-flask-app"
  image_tag_mutability = "MUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }

  tags = {
    Name = "devops-flask-app"
  }
}

