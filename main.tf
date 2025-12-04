provider "aws" {
  region  = "eu-central-1"
  profile = "lesson-5-6"
}

module "vpc" {
  source = "./vpc"

  vpc_name        = "homework-vpc"
  vpc_cidr        = "10.0.0.0/16"
  azs             = ["eu-central-1a", "eu-central-1b"]
  private_subnets = ["10.0.1.0/24", "10.0.2.0/24"]
  public_subnets  = ["10.0.101.0/24", "10.0.102.0/24"]
}

module "eks" {
  source = "./eks"

  cluster_name = "homework-cluster"
  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets
}