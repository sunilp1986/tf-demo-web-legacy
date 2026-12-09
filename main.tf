terraform {
  required_version = ">= 0.11, < 0.12"

  backend "s3" {
    bucket         = "tf-upgrade-demo-state-sunilp1986"
    key            = "legacy/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "tf-upgrade-demo-locks"
    encrypt        = true
  }
}

provider "aws" {
  version = "~> 2.70"
  region  = "${var.region}"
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

data "aws_subnet_ids" "default" {
  vpc_id = "${data.aws_vpc.default.id}"
}

module "sg" {
  source = "git::https://github.com/sunilp1986/terraform-aws-demo-web.git//modules/security-group?ref=v1.0.0"

  name   = "${var.app_name}"
  vpc_id = "${data.aws_vpc.default.id}"
  tags   = "${local.tags}"
}

module "web_blue" {
  source = "git::https://github.com/sunilp1986/terraform-aws-demo-web.git//modules/instance?ref=v1.0.0"

  name              = "${var.app_name}"
  color             = "blue"
  app_version       = "1.0"
  terraform_label   = "0.11"
  subnet_id         = "${element(sort(data.aws_subnet_ids.default.ids), 0)}"
  security_group_id = "${module.sg.security_group_id}"
  tags              = "${local.tags}"
}

resource "aws_eip" "web" {
  vpc  = true
  tags = "${merge(local.tags, map("Name", "${var.app_name}-eip"))}"
}

resource "aws_eip_association" "web" {
  allocation_id       = "${aws_eip.web.id}"
  instance_id         = "${module.web_blue.instance_id}"
  allow_reassociation = true
}
