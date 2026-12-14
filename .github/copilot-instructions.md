When reviewing Terraform files in `terraform/`:
1. Flag `enable_rate_limit = false` or any `aws_wafv2_web_acl` missing a `rate_based_statement` as a security anti-pattern (unrestricted IP traffic).
2. Recommend an IP-based rate limit (e.g., `limit = 100` per 60-second window) to block bot floods while allowing normal users.
3. Confirm RDS port 3306 is only open to the web server security group.
