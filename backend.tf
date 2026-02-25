terraform {
  backend "s3" {
    bucket = "primus-backend-bucket-terraform"
    key    = "custom-modules/terraform.tfstate"
    region = "us-east-1"
  }
}
