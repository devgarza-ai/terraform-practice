variable "project" {
  type        = string
  description = "The project name used in the resource prefix."
}

variable "environment" {
  type        = string
  description = "Allow only dev, test, prod for environment."
  default     = "dev"

  validation {
    condition     = contains(["dev", "test", "prod"], var.environment)
    error_message = "Please enter dev, test, or prod for the environment."
  }
}
