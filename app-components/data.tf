data "terraform_remote_state" "vpc" {
  backend             = "s3"
  config              = {
    bucket            = "terraform-b57"
    key               = "immutable/vpc/${var.ENV}/terraform.tfstate"
    region            = "us-east-1"
  }
}

data "terraform_remote_state" "alb" {
  backend             = "s3"
  config              = {
    bucket            = "terraform-b57"
    key               = "immutable/alb/${var.ENV}/terraform.tfstate"
    region            = "us-east-1"
  }
}

data "aws_ami" "ami" {
  most_recent      = true
  name_regex       = var.APP_VERSION == "_" ? "^${var.COMPONENT}-*" : "^${var.COMPONENT}-${var.APP_VERSION}"
  owners           = ["self"]
}
