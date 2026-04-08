resource "aws_api_gateway_rest_api" "books_api" {
  name = "books-api"
}

resource "aws_api_gateway_resource" "books" {
  rest_api_id = aws_api_gateway_rest_api.books_api.id
  parent_id   = aws_api_gateway_rest_api.books_api.root_resource_id
  path_part   = "books"
}

resource "aws_api_gateway_resource" "book_id" {
  rest_api_id = aws_api_gateway_rest_api.books_api.id
  parent_id   = aws_api_gateway_resource.books.id
  path_part   = "{id}"
}

resource "aws_api_gateway_method" "get_books" {
  rest_api_id   = aws_api_gateway_rest_api.books_api.id
  resource_id   = aws_api_gateway_resource.books.id
  http_method   = "GET"
  authorization = "NONE"
}

resource "aws_api_gateway_method" "post_books" {
  rest_api_id   = aws_api_gateway_rest_api.books_api.id
  resource_id   = aws_api_gateway_resource.books.id
  http_method   = "POST"
  authorization = "NONE"
}

resource "aws_api_gateway_method" "get_book_by_id" {
  rest_api_id   = aws_api_gateway_rest_api.books_api.id
  resource_id   = aws_api_gateway_resource.book_id.id
  http_method   = "GET"
  authorization = "NONE"
}

resource "aws_api_gateway_method" "put_book_by_id" {
  rest_api_id   = aws_api_gateway_rest_api.books_api.id
  resource_id   = aws_api_gateway_resource.book_id.id
  http_method   = "PUT"
  authorization = "NONE"
}

resource "aws_api_gateway_method" "delete_book_by_id" {
  rest_api_id   = aws_api_gateway_rest_api.books_api.id
  resource_id   = aws_api_gateway_resource.book_id.id
  http_method   = "DELETE"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "get_books" {
  rest_api_id             = aws_api_gateway_rest_api.books_api.id
  resource_id             = aws_api_gateway_resource.books.id
  http_method             = aws_api_gateway_method.get_books.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.book_get.invoke_arn
}

resource "aws_api_gateway_integration" "post_books" {
  rest_api_id             = aws_api_gateway_rest_api.books_api.id
  resource_id             = aws_api_gateway_resource.books.id
  http_method             = aws_api_gateway_method.post_books.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.book_create.invoke_arn
}

resource "aws_api_gateway_integration" "get_book_by_id" {
  rest_api_id             = aws_api_gateway_rest_api.books_api.id
  resource_id             = aws_api_gateway_resource.book_id.id
  http_method             = aws_api_gateway_method.get_book_by_id.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.book_get.invoke_arn
}

resource "aws_api_gateway_integration" "put_book_by_id" {
  rest_api_id             = aws_api_gateway_rest_api.books_api.id
  resource_id             = aws_api_gateway_resource.book_id.id
  http_method             = aws_api_gateway_method.put_book_by_id.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.book_put.invoke_arn
}

resource "aws_api_gateway_integration" "delete_book_by_id" {
  rest_api_id             = aws_api_gateway_rest_api.books_api.id
  resource_id             = aws_api_gateway_resource.book_id.id
  http_method             = aws_api_gateway_method.delete_book_by_id.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.book_delete.invoke_arn
}

resource "aws_lambda_permission" "allow_apigw_create" {
  statement_id  = "AllowExecutionFromAPIGatewayCreate"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.book_create.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.books_api.execution_arn}/*/*"
}

resource "aws_lambda_permission" "allow_apigw_get" {
  statement_id  = "AllowExecutionFromAPIGatewayGet"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.book_get.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.books_api.execution_arn}/*/*"
}

resource "aws_lambda_permission" "allow_apigw_put" {
  statement_id  = "AllowExecutionFromAPIGatewayPut"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.book_put.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.books_api.execution_arn}/*/*"
}

resource "aws_lambda_permission" "allow_apigw_delete" {
  statement_id  = "AllowExecutionFromAPIGatewayDelete"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.book_delete.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.books_api.execution_arn}/*/*"
}

resource "aws_api_gateway_deployment" "books_api" {
  rest_api_id = aws_api_gateway_rest_api.books_api.id

  depends_on = [
    aws_api_gateway_integration.get_books,
    aws_api_gateway_integration.post_books,
    aws_api_gateway_integration.get_book_by_id,
    aws_api_gateway_integration.put_book_by_id,
    aws_api_gateway_integration.delete_book_by_id
  ]

  triggers = {
    redeployment = sha1(jsonencode([
      aws_api_gateway_resource.books.id,
      aws_api_gateway_resource.book_id.id,
      aws_api_gateway_method.get_books.id,
      aws_api_gateway_method.post_books.id,
      aws_api_gateway_method.get_book_by_id.id,
      aws_api_gateway_method.put_book_by_id.id,
      aws_api_gateway_method.delete_book_by_id.id,
      aws_api_gateway_integration.get_books.id,
      aws_api_gateway_integration.post_books.id,
      aws_api_gateway_integration.get_book_by_id.id,
      aws_api_gateway_integration.put_book_by_id.id,
      aws_api_gateway_integration.delete_book_by_id.id
    ]))
  }

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_api_gateway_stage" "production" {
  rest_api_id   = aws_api_gateway_rest_api.books_api.id
  deployment_id = aws_api_gateway_deployment.books_api.id
  stage_name    = "production"
}
