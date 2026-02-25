module "ec2" {
  source        = "./modules/ec2"
  instance_name = var.instance_name
  instance_type = var.instance_type
  ami_id        = var.ami_id
}

module "iam" {
  source        = "./modules/iam"
  iam_user_name = var.iam_user_name
}

module "rds" {
  source                  = "./modules/rds"
  db_name                 = var.db_name
  allocated_storage       = var.allocated_storage
  rds_instance_class      = var.rds_instance_class
  db_username             = var.db_username
  db_password             = var.db_password
  db_parameter_group_name = var.db_parameter_group_name
}
