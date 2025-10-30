# tf-module-cloudwatch-dashboard

CloudWatch Dashboard for custom metrics visualization.

## Usage

```hcl
module "dashboard" {
  source = "./tf-module-cloudwatch-dashboard"

  dashboard_name = "app-metrics"
  dashboard_body = jsonencode({
    widgets = [
      {
        type = "metric"
        properties = {
          metrics = [
            ["AWS/EC2", "CPUUtilization"]
          ]
          period = 300
          stat   = "Average"
          region = "us-east-1"
          title  = "EC2 CPU"
        }
      }
    ]
  })
}
```
