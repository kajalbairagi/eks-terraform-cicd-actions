# Get available Availability Zones
data "aws_availability_zones" "available" {
  state = "available"
}

# Get current AWS account information
data "aws_caller_identity" "current" {}

# Get current AWS region
data "aws_region" "current" {}