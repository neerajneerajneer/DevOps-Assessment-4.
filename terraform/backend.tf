
terraform {
  backend "s3" {
    bucket         = "devops-tfstate-178341315622"
    key            = "devops/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "devops-terraform-locks"
    encrypt        = true
  }
}


