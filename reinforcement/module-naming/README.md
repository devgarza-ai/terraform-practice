# Reusable Terraform Naming Module

**Scope:** guided local module exercise · December 8, 2026 · no cloud resources.

## Objective

Call a child module with project and environment inputs, then expose its calculated prefix at the root. Centralizing naming rules is useful when multiple environments need consistent resource names.

```text
Root main.tf
    -> module.naming (source: ./modules/naming)
       -> variables.tf: project, environment
       -> outputs.tf: prefix
    <- module.naming.prefix
Root output: resource_prefix
```

| File | Responsibility |
| --- | --- |
| [main.tf](main.tf) | Selects the local child module, supplies values, and exposes the child output |
| [modules/naming/variables.tf](modules/naming/variables.tf) | Declares the child's inputs and defaults |
| [modules/naming/outputs.tf](modules/naming/outputs.tf) | Calculates the project's environment-specific prefix |
| [tests/naming.tftest.hcl](tests/naming.tftest.hcl) | Maintainer-authored plan-only assertion |

## Verify locally

From the repository root:

```bash
cd reinforcement/module-naming
terraform init -backend=false -input=false
terraform fmt -check -diff -recursive
terraform validate
terraform plan -input=false
terraform test
```

The expected root output change for a fresh checkout is:

```text
Changes to Outputs:
  + resource_prefix = "cloudops-dev-"
```

## Observed learner evidence

The learner initialized and formatted the initial configuration, validated it, and observed `No changes` from the first plan. With guidance, the child output and naming order were corrected and a root output was exposed using `module.naming.prefix`. The final plan displayed `cloudops-dev-` and explicitly indicated that saving the output would not change real infrastructure.

The exercise does not contain resource blocks or AWS data sources. No apply, cloud deployment, or live account verification was performed. A child output must be referenced through the module call in the parent; its internal values are not automatically root outputs.

## Source and maintenance

The root configuration and plan were visible in the learner's final editor and terminal evidence. Child input definitions came from the supplied practice file; the maintained child output is a minimal reconstruction consistent with the verified root reference and plan, rather than a verbatim upload of the final child file. Documentation and the regression test were prepared with AI assistance.

[Reinforcement index](../README.md)
