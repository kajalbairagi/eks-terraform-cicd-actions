resource "aws_ecr_repository" "hello_eks" {
  name                 = "hello-eks"
  image_tag_mutability = "IMMUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }
}