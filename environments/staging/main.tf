provider "aws" {
  region = "us-east-1"
}

# Staging Environment - Reusing modules with different parameters
module "networking" {
  source = "../../modules/networking"

  environment         = "staging"
  vpc_cidr            = "10.1.0.0/16"
  availability_zones  = ["us-east-1a", "us-east-1b", "us-east-1c"]
  public_subnet_cidrs = ["10.1.1.0/24", "10.1.2.0/24", "10.1.3.0/24"]
  private_subnet_cidrs = ["10.1.10.0/24", "10.1.11.0/24", "10.1.12.0/24"]
}

module "eks" {
  source = "../../modules/eks"

  environment            = "staging"
  cluster_name           = "staging-eks-cluster"
  vpc_id                = module.networking.vpc_id
  private_subnet_ids    = module.networking.private_subnet_ids
  node_group_desired_size = 3
}

module "iam" {
  source = "../../modules/iam"

  environment       = "staging"
  cluster_name      = module.eks.cluster_name
  oidc_provider_arn = module.eks.oidc_provider_arn
  oidc_provider_url = module.eks.oidc_provider_url
}

module "addons" {
  source = "../../modules/addons"

  environment             = "staging"
  cluster_name            = module.eks.cluster_name
  vpc_id                 = module.networking.vpc_id
  alb_controller_role_arn = module.iam.alb_controller_role_arn
  external_dns_role_arn   = module.iam.external_dns_role_arn
}

module "karpenter" {
  source = "../../modules/karpenter"

  environment        = "staging"
  cluster_name       = module.eks.cluster_name
  karpenter_role_arn = module.iam.karpenter_role_arn
  private_subnet_ids = module.networking.private_subnet_ids
}

module "monitoring" {
  source = "../../modules/monitoring"

  environment = "staging"
}

module "backup" {
  source = "../../modules/backup"

  environment        = "staging"
  cluster_name       = module.eks.cluster_name
  oidc_provider_arn  = module.eks.oidc_provider_arn
  oidc_provider_url  = module.eks.oidc_provider_url
  backup_bucket_name = "terraform-eks-platform-backups-staging"
}

module "security" {
  source = "../../modules/security"

  environment         = "staging"
  state_bucket_name   = "terraform-eks-platform-state-staging"
  dynamodb_table_name = "terraform-eks-platform-locks-staging"
  cluster_name        = module.eks.cluster_name
  oidc_provider_arn   = module.eks.oidc_provider_arn
  oidc_provider_url   = module.eks.oidc_provider_url
}
