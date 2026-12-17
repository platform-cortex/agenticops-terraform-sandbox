terraform {
  required_version = ">= 1.9.0"
}

resource "terraform_data" "web" {
  triggers_replace = ["v1"]
  input            = "web-v1"
  retention_days   = 30
}

resource "terraform_data" "cache" {
  input = "redis-7"
}

resource "terraform_data" "old_queue" {
  input = "sqs-legacy"
}
