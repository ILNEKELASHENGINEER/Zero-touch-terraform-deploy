output "server_ip" {
  value = aws_instance.ec2_instance.public_ip
}
output "private_key" {
    value = tls_private_key.ssh_key.private_key_openssh
    sensitive = true
}
output "instance_id" {
    value = aws_instance.ec2_instance.id
}

output "instance_link"{
    value = aws_instance.ec2_instance.arn
}