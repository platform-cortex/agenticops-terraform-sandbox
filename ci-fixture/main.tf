terraform {
  required_version = ">= 1.9.0"
}

# Bump the web tier to v2; the trigger forces a replacement.
resource "terraform_data" "web" {
  triggers_replace = ["v2"]
  input            = "web-v2"
}

# Rename the cache resource without recreating it.
moved {
  from = terraform_data.cache
  to   = terraform_data.cache_v2
}

resource "terraform_data" "cache_v2" {
  input = "redis-7"
}

# The legacy queue is retired: old_queue is removed on purpose.
