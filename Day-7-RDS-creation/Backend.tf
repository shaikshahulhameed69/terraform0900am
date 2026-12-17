terraform {
    backend "s3" {
        bucket = "terraform-pratice-bucket-day-5"
        key    = "terraform.tfstate"
        encrypt = true
        use_lockfile = true
        region = "us-east-1"    
    }
}