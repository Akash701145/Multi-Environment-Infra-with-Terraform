data "aws_caller_identity" "current" {}

resource "aws_s3_bucket" "remote-s3-bucket" {
  bucket = "${var.env}-${var.bucket_name}-${data.aws_caller_identity.current.account_id}"

  force_destroy = true

  tags = {
    Name        = "${var.env}-${var.bucket_name}"
    Environment = var.env
  }
}
