provider "aws" {
  region = "us-east-1"
}

provider "kubernetes" {
  host                   = module.eks.cluster_endpoint
  cluster_ca_certificate = base64decode(module.eks.cluster_ca_certificate) # Need to add this output to eks module
  exec {
    api_version = "client.authentication.k8s.io/v1beta1"
    args        = ["eks", "get-token", "--cluster-name", module.eks.cluster_name]
    command     = "aws"
  }
}

provider "helm" {
  kubernetes {
    host                   = module.eks.cluster_endpoint
    cluster_ca_certificate = base64decode(module.eks.cluster_ca_certificate)
    exec {
      api_version = "client.authentication.k8s.io/v1beta1"
      args        = ["eks", "get-token", "--cluster-name", module.eks.cluster_name]
      command     = "aws"
    }
  }
}

module "networking" {
  source = "../../modules/networking"

  environment         = "dev"
  vpc_cidr            = "10.0.0.0/16"
  availability_zones  = ["us-east-1a", "us-east-1b", "us-east-1c"]
  public_subnet_cidrs = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
  private_subnet_cidrs = ["10.0.10.0/24", "10.0.11.0/24", "10.0.12.0/24"]
}

module "eks" {
  source = "../../modules/eks"

  environment            = "dev"
  cluster_name           = "dev-eks-cluster"
  vpc_id                = module.networking.vpc_id
  private_subnet_ids    = module.networking.private_subnet_ids
  node_group_desired_size = 2
}

module "iam" {
  source = "../../modules/iam"

  environment       = "dev"
  cluster_name      = module.eks.cluster_name
  oidc_provider_arn = module.eks.oidc_provider_arn
  oidc_provider_url = module.eks.oidc_provider_url
}

module "addons" {
  source = "../../modules/addons"

  environment             = "dev"
  cluster_name            = module.eks.cluster_name
  vpc_id                 = module.networking.vpc_id
  alb_controller_role_arn = module.iam.alb_controller_role_arn
  external_dns_role_arn   = module.iam.external_dns_role_arn
}

module "karpenter" {
  source = "../../modules/karpenter"

  environment        = "dev"
  cluster_name       = module.eks.cluster_name
  karpenter_role_arn = module.iam.karpenter_role_arn
  private_subnet_ids = module.networking.private_subnet_ids
}

module "monitoring" {
  source = "../../modules/monitoring"

  environment = "dev"
}

module "backup" {
  source = "../../modules/backup"

  environment        = "dev"
  cluster_name       = module.eks.cluster_name
  oidc_provider_arn  = module.eks.oidc_provider_arn
  oidc_provider_url  = module.eks.oidc_provider_url
  backup_bucket_name = "terraform-eks-platform-backups-dev"
}

module "security" {
  source = "../../modules/security"

  environment         = "dev"
  state_bucket_name   = "terraform-eks-platform-state-dev"
  dynamodb_table_name = "terraform-eks-platform-locks-dev"
  cluster_name        = module.eks.cluster_name
  oidc_provider_arn   = module.eks.oidc_provider_arn
  oidc_provider_url   = module.eks.oidc_provider_url
}
