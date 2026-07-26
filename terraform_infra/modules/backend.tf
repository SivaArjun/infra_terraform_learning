terraform {
    backend "s3" {
        bucket = "company-terraform-state"
        key    = "production/network/terraform.tfstate"
        region = "ap-south-1"
        dynamodb_table = "terraform-lock"
        encrypt = true
    }
}