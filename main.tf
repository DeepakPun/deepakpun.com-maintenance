# 1. S3 Bucket for Maintenance Page
resource "aws_s3_bucket" "maintenance" {
  bucket = "deepakpun.com"
}

# 2. CloudFront Distribution
resource "aws_cloudfront_distribution" "cdn" {
  enabled             = true # Keep this always 'true' for fast switching
  is_ipv6_enabled     = true
  default_root_object = "index.html"
  aliases             = ["deepakpun.com", "www.deepakpun.com"]

  origin {
    domain_name = aws_s3_bucket.maintenance.bucket_regional_domain_name
    origin_id   = "S3-Maintenance"
  }

  default_cache_behavior {
    target_origin_id       = "S3-Maintenance"
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods        = ["GET", "HEAD"]
    cached_methods         = ["GET", "HEAD"]

    forwarded_values {
      query_string = false
      cookies { forward = "none" }
    }
  }

  viewer_certificate {
    acm_certificate_arn      = var.acm_certificate_arn
    ssl_support_method       = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
  }

  restrictions {
    geo_restriction { restriction_type = "none" }
  }
}

# 3. The DNS Switch (Route 53)
resource "aws_route53_record" "apex" {
  zone_id = var.route53_zone_id
  name    = "deepakpun.com"
  type    = "A"

  # If maintenance_mode is true, create an ALIAS to CloudFront
  # If false, point to the Droplet IP (requires different record block logic)
  # Standard practice for switching between Alias and A-Record:
  count = var.maintenance_mode ? 0 : 1
  ttl   = 300
  records = [var.droplet_ip]
}

resource "aws_route53_record" "maintenance_alias" {
  zone_id = var.route53_zone_id
  name    = "deepakpun.com"
  type    = "A"

  count = var.maintenance_mode ? 1 : 0
  alias {
    name                   = aws_cloudfront_distribution.cdn.domain_name
    zone_id                = aws_cloudfront_distribution.cdn.hosted_zone_id
    evaluate_target_health = false
  }
}
