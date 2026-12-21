#Create Security Group and Rules
terraform {
   backend "s3" {
  bucket        = "lab1-terraform-state"
  key = "terraform-state"
  region  = "us-east-1"
  use_lockfile = true
  }
}
