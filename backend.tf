
terraform {
  backend "s3" {
    bucket       = "kajal-eks-github-actions-state"
    key          = "eks/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
