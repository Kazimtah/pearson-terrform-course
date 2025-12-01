# import {
#   to = aws_lambda_function.this
#   id = "manually-created-lambda"
# }

data "archive_file" "my_archive" {
    type = "zip"
    source {
      
    }
  
}
resource "aws_lambda_function" "example" {
  architectures                      = ["x86_64"]
  code_signing_config_arn            = null
  description                        = null
  filename                           = null
  function_name                      = "manually-created-lambda"
  handler                            = "index.handler"
  layers                             = []
  publish                            = null
  region                             = "us-east-1"
  replace_security_groups_on_destroy = null
  replacement_security_group_ids     = null
  reserved_concurrent_executions     = -1
  role                               = "arn:aws:iam::381492270225:role/service-role/manually-created-lambda-role-4bd087e4"
  runtime                            = "nodejs22.x"
  skip_destroy                       = false
  source_code_hash                   = null
  source_kms_key_arn                 = null
  tags                               = {}
  tags_all                           = {}
  timeout                            = 3
  ephemeral_storage {
    size = 512
  }
  logging_config {
    application_log_level = null
    log_format            = "Text"
    log_group             = "/aws/lambda/manually-created-lambda"
    system_log_level      = null
  }
}

