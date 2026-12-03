resource "aws_s3_bucket" "terraform_test" {
  bucket = "prem-gitops-platform-559401928651"

  tags = {
    Name        = "terraform-test"
    Environment = "dev"
    Project     = "gitops-platform"
  }
}