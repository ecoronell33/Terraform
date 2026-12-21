resource "aws_s3_bucket" "s3store" {
  bucket = "nautilus-s3-12956"

}


resource "aws_s3_bucket_ownership_controls" "controls3" {
  bucket = aws_s3_bucket.s3store.id
  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}


resource "aws_s3_bucket_public_access_block" "blocks3" {
  bucket = aws_s3_bucket.s3store.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}


resource "aws_s3_bucket_acl" "acls3" {
  depends_on = [
    aws_s3_bucket_ownership_controls.controls3,
    aws_s3_bucket_public_access_block.blocks3,
  ]

  bucket = aws_s3_bucket.s3store.id
  acl    = "public-read"
}
