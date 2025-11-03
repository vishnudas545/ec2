terraform {
  backend "s3" {
    bucket = "terraform-swiggy-project"
    key    = "terraform.tfstate"
    region = "ap-south-1"
  }
}

