terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.44.0"
    }
  }
}

provider "aws" {
  # Configuration options
}

resource "aws_s3_bucket" "sample" {
  bucket = "sathya.with.friends"

  tags = {
    Name        = "sathya-tf-test-bucket"
    Environment = "Dev"
  }
}
