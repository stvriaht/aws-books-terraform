resource "aws_lambda_function" "book_create" {
  function_name    = "bookcreate"
  role             = var.lab_role_arn
  runtime          = "python3.12"
  handler          = "bookcreate.lambda_handler"
  filename         = "${path.module}/bookcreate.zip"
  source_code_hash = filebase64sha256("${path.module}/bookcreate.zip")

  environment {
    variables = {
      TABLE_NAME = aws_dynamodb_table.books.name
    }
  }
}

resource "aws_lambda_function" "book_get" {
  function_name    = "bookget"
  role             = var.lab_role_arn
  runtime          = "python3.12"
  handler          = "bookget.lambda_handler"
  filename         = "${path.module}/bookget.zip"
  source_code_hash = filebase64sha256("${path.module}/bookget.zip")

  environment {
    variables = {
      TABLE_NAME = aws_dynamodb_table.books.name
    }
  }
}

resource "aws_lambda_function" "book_put" {
  function_name    = "bookput"
  role             = var.lab_role_arn
  runtime          = "python3.12"
  handler          = "bookput.lambda_handler"
  filename         = "${path.module}/bookput.zip"
  source_code_hash = filebase64sha256("${path.module}/bookput.zip")

  environment {
    variables = {
      TABLE_NAME = aws_dynamodb_table.books.name
    }
  }
}

resource "aws_lambda_function" "book_delete" {
  function_name    = "bookdelete"
  role             = var.lab_role_arn
  runtime          = "python3.12"
  handler          = "bookdelete.lambda_handler"
  filename         = "${path.module}/bookdelete.zip"
  source_code_hash = filebase64sha256("${path.module}/bookdelete.zip")

  environment {
    variables = {
      TABLE_NAME = aws_dynamodb_table.books.name
    }
  }
}