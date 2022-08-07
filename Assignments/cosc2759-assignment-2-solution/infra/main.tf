terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 3"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

terraform {
  backend "s3" {
    bucket            = "rmit-tfstate-ofh4d7"
    key               = "assignment-2/infra-deployment"
    region            = "us-east-1"
    dynamodb_endpoint = "https://dynamodb.us-east-1.amazonaws.com"
    dynamodb_table    = "rmit-locktable-ofh4d7"
  }
}
