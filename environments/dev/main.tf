# VPC Module

module "vpc" {

  source = "../../modules/vpc"

  environment = var.environment

  vpc_cidr    = var.vpc_cidr
  subnet_cidr = var.subnet_cidr
}


# Security Group Module

module "security_group" {

  source = "../../modules/security-group"

  environment = var.environment

  vpc_id = module.vpc.vpc_id
}


# EC2 Module

module "ec2" {

  source = "../../modules/ec2"

  environment = var.environment

  instance_type  = var.instance_type
  instance_count = var.instance_count

  subnet_id         = module.vpc.public_subnet_id
  security_group_id = module.security_group.security_group_id
}