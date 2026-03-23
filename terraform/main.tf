terraform {
  required_version = ">= 1.7.0"
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 5.0" }
    azurerm = { source = "hashicorp/azurerm", version = "~> 3.95" }
  }
}

provider "aws" { region = var.aws_region }
provider "azurerm" { features {} }

module "aws_eks" {
  source       = "./modules/aws_eks"
  environment  = var.environment
  cluster_name = "eks-devops-${var.environment}"
  vpc_cidr     = "10.0.0.0/16"
}

module "azure_aks" {
  source              = "./modules/azure_aks"
  environment         = var.environment
  resource_group_name = "rg-devops-${var.environment}"
  location            = var.azure_location
}

module "databases" {
  source              = "./modules/databases"
  environment         = var.environment
  aws_vpc_id          = module.aws_eks.vpc_id
  aws_subnet_ids      = module.aws_eks.private_subnet_ids
  azure_rg_name       = module.azure_aks.resource_group_name
  azure_location      = var.azure_location
  db_password_secret  = var.db_password_secret_arn
}
