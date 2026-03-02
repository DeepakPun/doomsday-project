terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# 1. Create the S3 bucket
resource "aws_s3_bucket" "doomsday_site" {
  bucket = "avengers-doomsday-countdown-2026"
}

# 2. Configure it for Static Website Hosting
resource "aws_s3_bucket_website_configuration" "hosting" {
  bucket = aws_s3_bucket.doomsday_site.id
  index_document {
    suffix = "index.html"
  }
}

# 3. Disable "Block Public Access" (S3 is private by default)
resource "aws_s3_bucket_public_access_block" "public_access" {
  bucket = aws_s3_bucket.doomsday_site.id
  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

# 4. Add a Policy so people can actually READ your files
resource "aws_s3_bucket_policy" "read_access" {
  bucket = aws_s3_bucket.doomsday_site.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Sid       = "PublicRead"
      Effect    = "Allow"
      Principal = "*"
      Action    = "s3:GetObject"
      Resource  = "${aws_s3_bucket.doomsday_site.arn}/*"
    }]
  })
  depends_on = [ aws_s3_bucket_public_access_block.public_access ]
}

# 5. Show us the URL when it's done!
output "website_url" {
  value = aws_s3_bucket_website_configuration.hosting.website_endpoint
}