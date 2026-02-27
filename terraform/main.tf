#mentioning the aws provider to terraform
provider "aws" {
    region = var.region
}


#generate ssh key
resource "tls_private_key" "ssh_key" {
    algorithm = "RSA"
    rsa_bits = 4096
}

#register public key in aws
resource "aws_key_pair" "key_pair" {
  key_name_prefix = "directus_vega_key-"
  public_key = tls_private_key.ssh_key.public_key_openssh
}

#creating vpc
resource "aws_vpc" "main_vpc" {
    cidr_block = "10.0.0.0/16"
  
}

#create security group
resource "aws_security_group" "vega_securitygrp" {

    name = "vega_securitygrp"
    vpc_id = aws_vpc.main_vpc.id
    description = "assing the required security permission like ssh, http and directus"

    ingress  {
        description = "SSH"
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    ingress  {
        description = "HTTP"
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    ingress {
        description = "HTTPS"
        from_port = 443
        to_port = 443
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    ingress  {
        description = "Directus"
        from_port = 8055
        to_port = 8055
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
}

#create ec2 instance
resource "aws_instance" "ec2_instance" {
    ami = "ami-0030e4319cbf4dbf2"
    instance_type = var.instance_type

    key_name = aws_key_pair.key_pair.key_name
    vpc_security_group_ids = [ aws_security_group.vega_securitygrp.id ]

    user_data = file("docker_install.sh")

    tags = {
      Name = "Directus-server"
    }
  
}