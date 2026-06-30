module "ecr" {
  source = "./modules/ecr"

  repository_name = var.project_name
}

module "vpc" {
  source = "./modules/vpc"

  project_name = var.project_name
}
module "alb" {
  source = "./modules/alb"

  project_name      = var.project_name
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
}
module "ecs" {
  image_uri             = "576393818575.dkr.ecr.us-east-1.amazonaws.com/threat-composer:latest"
  source                = "./modules/ecs"
  target_group_arn      = module.alb.target_group_arn
  project_name          = var.project_name
  vpc_id                = module.vpc.vpc_id
  public_subnet_ids     = module.vpc.public_subnet_ids
  alb_security_group_id = module.alb.alb_security_group_id
}