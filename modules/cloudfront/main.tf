# Creating the CloudFront Origin Access Identity (OAI)
resource "aws_cloudfront_origin_access_identity" "s3_oai" {
  comment = "${var.project_name}-${var.environment}-s3-oai"
}

# Create CloudFront distribution
resource "aws_cloudfront_distribution" "main" {
  origin {
    domain_name = var.s3_bucket_domain
    origin_id   = "S3-${var.s3_bucket_id}"
    
    s3_origin_config {
      origin_access_identity = aws_cloudfront_origin_access_identity.s3_oai.cloudfront_access_identity_path
    }
  }

  enabled             = true
  is_ipv6_enabled     = true
  comment             = "${var.project_name}-${var.environment}-distribution"
  default_root_object = "index.html"

  # Custom domain (if provided) - disabled for now
  # aliases = var.domain_name != "" ? [var.domain_name] : []

  default_cache_behavior {
    allowed_methods        = ["HEAD", "DELETE", "POST", "GET", "OPTIONS", "PUT", "PATCH"]
    cached_methods         = ["GET", "HEAD"]
    target_origin_id       = "S3-${var.s3_bucket_id}"
    compress               = true
    viewer_protocol_policy = "redirect-to-https"

    forwarded_values {
      query_string = false
      cookies {
        forward = "none"
      }
    }

    min_ttl     = 0
    default_ttl = 3600
    max_ttl     = 86400
  }

  

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  # # Default SSL certificate for CloudFront domain
 viewer_certificate {
  cloudfront_default_certificate = true
 }

  tags = {
    Name        = "${var.project_name}-${var.environment}-distribution"
    Environment = var.environment
  }
}

# Create S3 bucket policy to allow CloudFront access
resource "aws_s3_bucket_policy" "cloudfront_access" {
  bucket = var.s3_bucket_id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "AllowCloudFrontOAI"
        Effect = "Allow"
        Principal = {
          AWS = aws_cloudfront_origin_access_identity.s3_oai.iam_arn
        }
        Action   = "s3:GetObject"
        Resource = "${var.s3_bucket_arn}/*"
      }
    ]
  })
}
