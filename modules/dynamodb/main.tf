# Creating the DynamoDB table for website data
resource "aws_dynamodb_table" "website_data" {
  name           = "${var.project_name}-${var.environment}-website-data"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "id"

  attribute {
    name = "id"
    type = "S"
  }

  tags = {
    Name        = "${var.project_name}-${var.environment}-website-data"
    Environment = var.environment
  }
}
