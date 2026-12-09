variable "region" {
  default = "us-east-1"
}

variable "app_name" {
  default = "tfdemo-web"
}


variable "security_group_id" {
  type        = string
  description = "Shared security group, now owned by tf-demo-web-modern"
  default     = "sg-05de7707996b736e6"
}
