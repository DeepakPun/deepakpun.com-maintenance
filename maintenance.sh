#!/bin/bash

# Configuration - Replace with your actual bucket name
PRIMARY_BUCKET="deepakpun.com"

echo "🛠️  Starting Maintenance Mode Deployment..."

# 1. Sync local folder to S3 and DELETE everything else in the bucket
# The '.' refers to your current local directory
echo "🧹 Wiping old files and uploading maintenance page to $PRIMARY_BUCKET..."
aws s3 sync . s3://$PRIMARY_BUCKET --delete --acl public-read --exclude "*" --include "index.html"

# 2. Confirm the Upload
if [ $? -eq 0 ]; then
    echo "✅ Maintenance page is LIVE at http://$PRIMARY_BUCKET.s3-website-us-east-1.amazonaws.com"
else
    echo "❌ Deployment failed. Check your AWS CLI permissions."
    exit 1
fi

echo "🚀 Phase 4: Continuous Deployment complete."

# Summary of What We Accomplished
# Phase 1: Maintenance Page Development: Created a glassmorphism HTML page with a dynamic JavaScript countdown timer.
# Phase 2: S3 Infrastructure: Configured two S3 buckets (deepakpun.com and www) with one acting as a content host and the other as a redirector.
# Phase 3: AWS CLI Syncing: Mastered the aws s3 sync command with --delete, --exclude, and --include flags to ensure only the maintenance page was uploaded.
# Phase 4: Global SSL (ACM): Requested and validated a public SSL certificate in us-east-1 to enable HTTPS.
# Phase 5: CDN Deployment (CloudFront): Created a global distribution with SNI-only (Free Tier) to serve your site securely and at high speed.
# Phase 6: DNS Traffic Shifting: Flipped your live domain from a DigitalOcean Droplet to AWS using Route 53 Alias records, and then flipped it back.
# Phase 7: Infrastructure De-provisioning: Successfully disabled and deleted the CloudFront distribution to keep your AWS account clean.

# Summary of Our DevOps Journey
# We essentially built a Production-Grade Deployment Pipeline in one afternoon:
# The Content: Created a modern, glassmorphism maintenance page with a live JS timer.
# The Storage: Provisioned S3 Buckets to host the static assets.
# The Delivery: Set up a CloudFront CDN to serve the page globally with HTTPS (via AWS ACM).
# The Automation: Transitioned from manual CLI commands to Terraform.
# The Logic: Used Conditional Ternaries in Terraform code to create a "logic switch" between two different cloud providers (AWS and DigitalOcean).
# The Cleanup: Learned how to Import existing resources so Terraform could "take over" the management of things you built manually.