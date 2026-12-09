# Terraform Foundations Reinforcement

Two guided local exercises from December 8, 2026, complement the numbered course practice. They isolate Terraform's expression and module behavior without providers, remote state, or AWS resources.

| Exercise | Focus | Observed learner result |
| --- | --- | --- |
| [Reusable naming module](module-naming/README.md) | Local module source, scoped inputs, child outputs, root output references | Plan displayed `cloudops-dev-` |
| [Configuration inputs and guardrails](configuration-inputs/README.md) | Required inputs, default overrides, validation, locals and outputs | Plan displayed `cloudops-prod-`; invalid input rejected and corrected |

## Working safely

Use Terraform 1.17.x, the repository's existing CLI baseline. Run each command in the selected exercise root. No AWS identity, provider plugins or cloud backend are required for these two roots.

The code is guided learning material, not an independent assessment or a production deployment. These exercises use plan-only tests added during repository maintenance; see [Terraform checks](../.github/workflows/terraform-checks.yml). The learner's observed results and the scope of the maintained files are recorded in the [verification ledger](../docs/verification.md).

[Back to exercise guide](../README.md)
