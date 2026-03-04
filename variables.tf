
variable "do_token" {
  description = "DigitalOcean API Token"
  type        = string
  sensitive   = true
}

variable "maintenance_mode" {
  description = "Toggle to enable/disable maintenance page"
  type        = bool
  default     = false
}

variable "droplet_ip" {
  description = "The IP address of your DigitalOcean Droplet"
  type        = string
}

variable "acm_certificate_arn" {
  description = "The ARN of the SSL certificate in us-east-1"
  type        = string
}

variable "route53_zone_id" {
  description = "The ID of the Route 53 Hosted Zone"
  type        = string
}

