output "security_group_id" {
  value = module.sg.id
}

output "blue_instance_id" {
  value = module.web_blue.id
}

output "eip_allocation_id" {
  value = aws_eip.web.id
}

output "eip_association_id" {
  value = aws_eip_association.web.id
}

output "public_ip" {
  value = aws_eip.web.public_ip
}

