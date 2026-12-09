output "security_group_id" {
  value = "${module.sg.security_group_id}"
}

output "blue_instance_id" {
  value = "${module.web_blue.instance_id}"
}

output "eip_allocation_id" {
  value = "${aws_eip.web.id}"
}

output "eip_association_id" {
  value = "${aws_eip_association.web.id}"
}

output "public_ip" {
  value = "${aws_eip.web.public_ip}"
}
