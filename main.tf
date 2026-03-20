terraform {
  required_providers {
    random = {
      source  = "registry.terraform.io/hashicorp/random"
      version = "~> 3.4"
    }

    aws = {
      source  = "registry.terraform.io/hashicorp/aws"
      version = "~> 4.0"
    }
  }
}
variable "googleOidcClientId" {
  type      = string
  sensitive = true
}

variable "googleOidcClientSecret" {
  type      = string
  sensitive = true
}

variable "googleOidcDiscoveryUrl" {
  type      = string
  default   = "https://accounts.google.com/.well-known/openid-configuration"
}

provider "random" {}
provider "aws" {}

resource "random_pet" "google_oidc_client" {
  length = 2
}


resource "aws_ssm_parameter" "google_oidc_client_id" {
  name        = "/google_oidc_client/${random_pet.google_oidc_client.id}/client_id"
  description = "client id for google oidc client ${random_pet.google_oidc_client.id}"
  type        = "SecureString"
  value       = var.googleOidcClientId
}

resource "aws_ssm_parameter" "google_oidc_client_secret" {
  name        = "/google_oidc_client/${random_pet.google_oidc_client.id}/client_secret"
  description = "client secret for google oidc client ${random_pet.google_oidc_client.id}"
  type        = "SecureString"
  value       = var.googleOidcClientSecret
}


output "googleOidcClientId" {
  value = aws_ssm_parameter.google_oidc_client_id.arn
}

output "googleOidcClientSecret" {
  value = aws_ssm_parameter.google_oidc_client_secret.arn
}

output "googleOidcDiscoveryUrl" {
  value = var.googleOidcDiscoveryUrl
}
