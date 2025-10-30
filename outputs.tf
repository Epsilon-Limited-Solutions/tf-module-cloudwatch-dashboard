output "dashboard_arn" {
  description = "Dashboard ARN"
  value       = aws_cloudwatch_dashboard.this.dashboard_arn
}
