bucket       = "aws-terraform-eks-3245"
key          = "aws-eks-cluster/terraform.tfstate"
region       = "us-east-1"
encrypt      = true
use_lockfile = true # S3 native locking, no DynamoDB table needed