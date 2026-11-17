
terraform {
  backend "s3" {
    bucket         = "REPLACE_WITH_YOUR_UNIQUE_BUCKET_NAME"
    key            = "devops/terraform.tfstate"
    region         = "eu-west-1"
    dynamodb_table = "devops-terraform-locks"
    encrypt        = true
  }
}
