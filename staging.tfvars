aws_region     = "ap-south-1"
project_name   = "terraform-infra"
environment    = "staging"
vpc_cidr       = "10.1.0.0/16"
public_subnets = ["10.1.1.0/24", "10.1.2.0/24"]
private_subnets = ["10.1.11.0/24", "10.1.12.0/24"]
instance_type  = "t3.micro"