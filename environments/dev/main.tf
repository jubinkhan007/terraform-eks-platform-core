provider "aws" {
  region = "us-east-1"
}

module "networking" {
  source = "../../modules/networking"

  environment         = "dev"
  vpc_cidr            = "10.0.0.0/16"
  availability_zones  = ["us-east-1a", "us-east-1b", "us-east-1c"]
  public_subnet_cidrs = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
  private_subnet_cidrs = ["10.0.10.0/24", "10.0.11.0/24", "10.0.12.0/24"]
}

module "backend" {
  source = "../../modules/security"

  environment         = "dev"
  state_bucket_name   = "terraform-eks-platform-state-dev"
  dynamodb_table_name = "terraform-eks-platform-locks-dev"
}
