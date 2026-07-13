terraform {
  backend "s3" {
    bucket         = "project-gitops"
    key            = "envs/dev/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
  }
}
