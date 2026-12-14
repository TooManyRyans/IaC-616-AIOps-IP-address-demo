variable "aws_region" {
  default = "us-east-2"
}

variable "enable_rate_limit" {
  description = "Set to false for anti-pattern (unrestricted IP), true for good pattern (IP rate-limiting)"
  type        = bool
  default     = false
}

variable "rate_limit_threshold" {
  description = "Max requests per IP per evaluation window"
  type        = number
  default     = 100
}

variable "db_password" {
  description = "Master password for MySQL RDS"
  type        = string
  sensitive   = true
  default     = "DemoLampPass2026!"
}
