terraform {
  required_version = ">= 1.17, < 1.18"

  backend "s3" {
    bucket         = "tf-upgrade-demo-state-sunilp1986"
    key            = "legacy/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "tf-upgrade-demo-locks"
    encrypt        = true
  }
}

provider "aws" {
  region = var.region
}

locals {
  tags = {
    environment = "demo"
    demo        = "terraform-upgrade"
  }
}

data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

module "sg" {
  source = "git::https://github.com/sunilp1986/terraform-aws-demo-web.git//modules/security-group?ref=v2.0.0"

  name        = var.app_name
  environment = "demo"
  vpc_id      = data.aws_vpc.default.id
  tags        = local.tags
}

module "web_blue" {
  source = "git::https://github.com/sunilp1986/terraform-aws-demo-web.git//modules/instance?ref=v2.0.0"

  name                   = var.app_name
  environment            = "demo"
  color                  = "blue"
  app_version            = "1.0"
  terraform_label        = "0.11"
  subnet_id              = element(sort(data.aws_subnets.default.ids), 0)
  vpc_security_group_ids = [module.sg.id]
  tags                   = local.tags
}

resource "aws_eip" "web" {
  domain = "vpc"
  tags = merge(
    local.tags,
    {
      "Name" = "${var.app_name}-eip"
    },
  )
}

resource "aws_eip_association" "web" {
  allocation_id       = aws_eip.web.id
  instance_id         = module.web_blue.id
  allow_reassociation = true
}

