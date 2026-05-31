resource "aws_iam_user" "lb" {
  name = var.iam_user_name
  path = "/system/"
}

output "user_arn" {
  description = "ARN of the IAM user"
  value       = aws_iam_user.lb.arn
}
