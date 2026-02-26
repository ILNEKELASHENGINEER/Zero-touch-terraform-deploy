variable "region" {
    description = "AWS region"
    type = string
    default = "us-east-1"  
}

variable "instance_type" {
    description = "EC2 type"
    type = string
    default = "t2.micro"
  
}