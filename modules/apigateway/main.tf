# API Gateway -- REST API
resource "aws_api_gateway_rest_api" "main" {
  name        = "${var.project_name}-${var.environment}-api"
  description = "API for ${var.project_name} website"

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = {
    Name        = "${var.project_name}-${var.environment}-api"
    Environment = var.environment
  }
}

# Contact Form Endpoint
resource "aws_api_gateway_resource" "contact" {   //creating a new API path in API Gateway called /contact
  rest_api_id = aws_api_gateway_rest_api.main.id  //connecting this new path to main API
  parent_id   = aws_api_gateway_rest_api.main.root_resource_id  //says this path will be under the main root URL
  path_part   = "contact"   //Sets the URL part. For example, if my API is https://abc123.execute-api.com, this will create https://abc123.execute-api.com/contact.
}

resource "aws_api_gateway_method" "contact_post" {
  rest_api_id   = aws_api_gateway_rest_api.main.id   
  resource_id   = aws_api_gateway_resource.contact.id
  http_method   = "POST"  //means users can send data to /contact.
  authorization = "NONE"  //means anyone can send data without logging in.
}

resource "aws_api_gateway_integration" "contact_post" {
  rest_api_id = aws_api_gateway_rest_api.main.id
  resource_id = aws_api_gateway_resource.contact.id
  http_method = aws_api_gateway_method.contact_post.http_method
  integration_http_method = "POST"       //means the API will call the Lambda with POST
  type = "AWS_PROXY"  //tells API Gateway to pass the request directly to the Lambda.
  uri = var.contact_form_lambda_invoke_arn
}


# Lambda Permissions
resource "aws_lambda_permission" "contact_form" {
  statement_id  = "AllowExecutionFromAPIGateway"
  action        = "lambda:InvokeFunction"
  function_name = var.contact_form_lambda_function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.main.execution_arn}/*/*"
}


# API Gateway Deployment
resource "aws_api_gateway_deployment" "main" {
  depends_on = [
    aws_api_gateway_integration.contact_post
  ]

  rest_api_id = aws_api_gateway_rest_api.main.id

  # lifecycle {
  #   create_before_destroy = true
  # }
}

# API Gateway Stage
resource "aws_api_gateway_stage" "main" {
  deployment_id = aws_api_gateway_deployment.main.id
  rest_api_id   = aws_api_gateway_rest_api.main.id
  stage_name    = var.environment

  tags = {
    Name        = "${var.project_name}-${var.environment}-api-stage"
    Environment = var.environment
  }
}