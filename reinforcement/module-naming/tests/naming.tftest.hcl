# Maintainer-authored assertion; this test only plans the local configuration.
run "naming_prefix" {
  command = plan

  assert {
    condition     = output.resource_prefix == "cloudops-dev-"
    error_message = "The root must expose the project-environment prefix."
  }
}
