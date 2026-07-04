terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  default_tags {
    tags = {
      "pomelo:environment" = "management"
      "pomelo:service"     = "poc-380290fc"
      "pomelo:team-id"     = "team_platform"
      "pomelo:provisioner" = "spacelift"
    }
  }
}

data "aws_caller_identity" "current" {}

data "aws_region" "current" {}
