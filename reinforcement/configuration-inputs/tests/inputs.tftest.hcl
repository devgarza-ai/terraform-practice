# Maintainer-authored tests. Run from a clean checkout without local tfvars.
run "default_environment" {
  command = plan

  variables {
    project = "cloudops"
  }

  assert {
    condition     = output.resource_prefix == "cloudops-dev-"
    error_message = "The default environment must be dev."
  }
}

run "production_override" {
  command = plan

  variables {
    project     = "cloudops"
    environment = "prod"
  }

  assert {
    condition     = output.resource_prefix == "cloudops-prod-"
    error_message = "The supplied environment must override the default."
  }
}

run "reject_invalid_environment" {
  command = plan

  variables {
    project     = "cloudops"
    environment = "production"
  }

  expect_failures = [var.environment]
}
