module "vpc" {
  source = "../../modules/vpc"

  name       = "eks-prod"
  cidr_block = "192.168.0.0/16"

  azs             = ["ap-south-1a", "ap-south-1b"]
  public_subnets  = ["192.168.1.0/24", "192.168.2.0/24"]
  private_subnets = ["192.168.11.0/24", "192.168.12.0/24"]

  enable_nat_gateway = true
  single_nat_gateway = true

  tags = {
    Environment = "prod"
    ManagedBy   = "terraform"
  }
}

