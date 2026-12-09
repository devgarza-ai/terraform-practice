# Configuration Inputs and Guardrails

**Scope:** guided Terraform reinforcement, Lab 01 stages 1–4 · December 8, 2026 · no cloud resources.

## Objective

Accept a required project name and a controlled environment value, combine them in a local expression, and expose the resulting resource prefix. This pattern separates configuration from naming logic and rejects unsupported input before provisioning.

| File | Responsibility |
| --- | --- |
| [variables.tf](variables.tf) | Required project string, environment default, allowed-value validation |
| [terraform.tfvars.example](terraform.tfvars.example) | Non-sensitive example values, kept separate from the declarations |
| [locals.tf](locals.tf) | Shared expression combining the inputs |
| [outputs.tf](outputs.tf) | Root output exposing the result |
| [tests/inputs.tftest.hcl](tests/inputs.tftest.hcl) | Maintainer-authored plan-only defaults, override, and rejection checks |

## Verify the expected behavior

Run from the repository root in a clean checkout, without local variable overrides:

```bash
cd reinforcement/configuration-inputs
terraform init -backend=false -input=false
terraform fmt -check -diff -recursive
terraform validate
terraform test
terraform plan -input=false -var-file=terraform.tfvars.example
```

Expected output:

```text
Changes to Outputs:
  + resource_prefix = "cloudops-prod-"
```

The original exercise used the automatically loaded local `terraform.tfvars`. This repository tracks only the example file; the command above selects it explicitly. It is not a file of process environment variables.

Check the guardrail by deliberately overriding the example:

```bash
terraform plan -input=false -var-file=terraform.tfvars.example -var='environment=production'
```

This command is expected to fail. `production` is not in the exact allowlist `dev`, `test`, `prod`. The intended recovery is to remove the invalid override and repeat the valid plan:

```bash
terraform plan -input=false -var-file=terraform.tfvars.example
```

## Observed learner evidence

| Check | Observed result |
| --- | --- |
| Required project input | Terraform prompted before the learner provided a value |
| Local input values | The local tfvars file supplied project `cloudops` and environment `prod`; `-input=false` required no prompt |
| Configuration checks | Initialization, recursive formatting, and validation succeeded |
| Valid plan | `resource_prefix = "cloudops-prod-"` |
| Intentional invalid input | Plan rejected `environment = "production"` through the custom validation rule |
| Recovery | Learner identified the allowlist, restored `prod`, and verified the expected output again |

The learner typed the configuration during guided practice and supplied the editor/terminal evidence. The published configuration is transcribed from that evidence with standard formatting and a more precise project description. The automated tests and documentation are maintenance additions, not previously observed learner test results.

These plans contain output calculations only. No apply, AWS resource creation, or independent-assessment completion is claimed.

[Reinforcement index](../README.md)
