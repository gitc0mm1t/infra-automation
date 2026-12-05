locals {
  # Used to build resource names such as "infra-automation-dev-vpc"
  name_prefix = "${var.project_name}-${var.environment}"
}
