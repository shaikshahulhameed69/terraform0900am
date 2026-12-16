terraform {
    backend "s3" {
        bucket = "terraform-pratice-bucket-day-5"
        key    = "terraform.tfstate"
        region = "us-east-1"    
    }
}