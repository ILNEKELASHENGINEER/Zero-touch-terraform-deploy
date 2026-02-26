terraform {
    required_version = "1.14.6"

    required_providers {
      aws = {
        source = "hashicorp/aws"
        version = ">=6.32.1"
      }

      tls = {
        source = "hashicorp/tls"
        version = ">4.0"
      }
    }
}