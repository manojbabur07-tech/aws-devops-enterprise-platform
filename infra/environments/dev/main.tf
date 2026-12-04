module "vpc" {
  source             = "../../modules/vpc"
  project_name       = "enterprise-devops-dev"
  aws_region         = "ap-south-1"
  enable_nat_gateway = false
}

output "dev_vpc_id" {
  value = module.vpc.vpc_id
}

output "dev_db_subnet_ids" {
  value = module.vpc.db_subnet_ids
}
