# Remote state configuration for the EC2 instances module.
# State is stored in S3 so it is shared, encrypted at rest, and protected
# from concurrent Terraform runs using S3-native state locking.
terraform {
  backend "s3" {
    # S3 bucket that stores Terraform state files.
    bucket = "wezvatech-akdec-2026-tfstate"

    # Path/key inside the bucket where the dev EC2 state is stored.
    key = "product-name/envs/dev/ec2/instance.tfstate"

    # AWS region where the S3 state bucket exists.
    region = "ap-south-1"

    # Encrypt the Terraform state file at rest in S3.
    encrypt = true

    # Enable S3-native state locking using a .tflock file alongside the state.
    # Requires Terraform 1.10 or newer; no DynamoDB lock table is required.
    use_lockfile = true
  }
}
