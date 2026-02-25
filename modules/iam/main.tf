resource "aws_iam_user" "lb" {
  name = var.iam_user_name
  path = "/system/"
}
