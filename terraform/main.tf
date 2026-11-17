
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "eu-west-1"
}
# Networking module
module "vpc" {
  source = "./modules/vpc"
}
module "ecr" {
  source = "./modules/ecr"
}

module "ecs" {
  source = "./modules/ecs"

  ecr_repository_url    = module.ecr.repository_url
  private_subnet_id     = module.vpc.private_subnet_id
  ecs_security_group_id = module.security.ecs_security_group_id
  target_group_arn      = module.alb.target_group_arn
}

module "alb" {
  source = "./modules/alb"

  vpc_id                = module.vpc.vpc_id
  public_subnet_id      = module.vpc.public_subnet_id
  public_subnet_2_id    = module.vpc.public_subnet_2_id
  alb_security_group_id = module.security.alb_security_group_id
}

module "security" {
  source = "./modules/security"
  vpc_id = module.vpc.vpc_id
}
