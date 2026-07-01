# Unit Tests for tf-atom-route53-zone-aws
#
# These tests use a mock AWS provider — no real AWS calls are made.
# They assert only on plan-KNOWN values (tf-label enabled pass-through),
# never on computed arn/id values that are unknown under a mock provider.
#
# Run with:    terraform test -test-directory=tests/unit
# Run verbose: terraform test -test-directory=tests/unit -verbose

mock_provider "aws" {}

# Required inputs for every run: tf-label context (namespace/stage/name).
variables {
  namespace = "eg"
  stage     = "test"
  name      = "thing"
}

# ---------------------------------------------------------------------------
# Test: module is enabled by default and reports enabled=true
# ---------------------------------------------------------------------------
run "creates_when_enabled" {
  command = plan

  assert {
    condition     = output.enabled == true
    error_message = "Module should be enabled by default (output.enabled must be true)."
  }
}

# ---------------------------------------------------------------------------
# Test: setting enabled=false disables the module (creates nothing)
# ---------------------------------------------------------------------------
run "disabled_creates_nothing" {
  command = plan

  variables {
    enabled = false
  }

  assert {
    condition     = output.enabled == false
    error_message = "With enabled=false the module must report output.enabled=false and create no resources."
  }
}
