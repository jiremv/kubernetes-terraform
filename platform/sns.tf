resource "aws_sns_topic" "platform_alerts" {
  name = "${local.project}-${local.env}-alerts"
}