# Terraform Practice · AWS Foundations

**Ivan Garza · AWS Certified Cloud Practitioner (CLF-C02) · [devgarza-ai](https://github.com/devgarza-ai)**

[![Terraform checks](https://github.com/devgarza-ai/terraform-practice/actions/workflows/terraform-checks.yml/badge.svg)](https://github.com/devgarza-ai/terraform-practice/actions/workflows/terraform-checks.yml)

A documented collection of Terraform course exercises and applied AWS projects covering networking, S3, remote state, EC2 bootstrapping, website delivery, data-source lookups, and input variables. Each runnable numbered exercise is an independent Terraform root with a focused learning objective and its own provider lock file. Additional local reinforcement isolates Terraform fundamentals without cloud resources.

[Exercise guide](#exercise-guide) · [Reinforcement](#guided-reinforcement) · [Workflow](docs/workflow.md) · [Verification](docs/verification.md) · [Review notes](docs/review-notes.md) · [Attribution](ATTRIBUTION.md)

## Exercise guide

| Exercise | What it demonstrates | Starting point |
| --- | --- | --- |
| **01 · VPC foundations** | VPC, public routing, a second subnet, and resource references | [Open exercise](01-vpc-foundations/README.md) |
| **02 · HCL building blocks** | Common block types and reference syntax; a non-runnable reference | [Open reference](02-hcl-building-blocks/README.md) |
| **03 · First S3 project** | Provider requirements, random suffixes, S3 creation, and outputs | [Open exercise](03-first-s3-project/README.md) |
| **04 · S3 remote state** | Partial configuration, separate state keys, encryption, and native locking | [Open exercise](04-s3-backend/README.md) |
| **05 · EC2 and NGINX** | A public web-server lab, shared tags, security rules, and bootstrapping | [Open exercise](05-ec2-nginx/README.md) |
| **06 · S3 static website** | Bucket policy, website documents, HTML uploads, and change detection | [Open exercise](06-s3-static-website/README.md) |
| **07 · AWS data sources** | Regional AMI discovery, account/Region/AZ context, tagged VPC lookup, and policy JSON generation | [Open exercise](07-data-sources/README.md) |
| **08 · Input variables** | Typed inputs, defaults, resource references, validation, and mocked plan tests | [Open exercise](08-input-vars-local-outputs/README.md) |

## Guided reinforcement

Two provider-free exercises isolate how Terraform values move through a configuration and how input guardrails fail safely.

| Lab | Focus | Observed plan result |
| --- | --- | --- |
| [Reusable naming module](reinforcement/module-naming/README.md) | Root/child modules, input boundaries, outputs | `cloudops-dev-` |
| [Configuration inputs and guardrails](reinforcement/configuration-inputs/README.md) | Input overrides, locals, outputs, rejected input and recovery | `cloudops-prod-` |

These are guided exercises, separate from the eight numbered course exercises. No AWS apply is claimed. [Open the reinforcement guide](reinforcement/README.md).

## Applied projects

| Project | What I built | Evidence |
| --- | --- | --- |
| **[Pestech preview](projects/pestech-preview/README.md)** | A temporary business-site preview using EC2/Nginx, private S3 releases, scoped IAM, SSM deployment, and CloudFront HTTPS | [Architecture image](projects/pestech-preview/docs/Pestech_AWS_Architecture_Desktop.svg) · [Verified deployment](projects/pestech-preview/docs/verification.md) |

Pestech was deployed and checked on November 6, 2026, including a final Terraform plan with no changes. The learner-uploaded Terraform source and provider lock file are published with formatting-only normalization. The project page records deployment evidence and the separately supplied website artifact.

## How the repository is organized

Each numbered folder has one purpose. Run Terraform from the exercise folder you intend to manage. The top-level directory is a repository index, not a deployable root.

The HCL reference keeps its `.tf.example` extension because its external bucket and child module were placeholders in the supplied exercise. The validation workflow checks all seven runnable course exercises, the separate Pestech project, and both provider-free reinforcement roots. Pestech uses Terraform 1.17.1 to match its supplied version constraint; the existing course checks retain 1.17.0.

## Work locally

Use Terraform **1.17.x** in an isolated learning environment. AWS-backed exercises require an appropriate AWS identity for plans and deployments; credentials belong in a local profile or environment, outside this repository. The reinforcement roots have no AWS dependencies or provider lock files.

Start with a configuration-only check:

```bash
cd 01-vpc-foundations
terraform init -backend=false
terraform fmt -check
terraform validate
```

For a deliberate deployment, follow the selected exercise's README and the [full workflow](docs/workflow.md). Review the plan before applying. Keep the same root, state, and backend when destroying the resources you created.

## Evidence and scope

The uploaded work and course records establish the learning context. The learner confirmed that the S3 website worked and was destroyed; the EC2 exercise checklist also records deployment and destruction. The supplied recording independently shows a successful three-resource network apply and matching console routes.

The repository's maintenance changes are documented separately. Formatting and validation checks establish configuration consistency; they do not establish a new AWS deployment, a successful bootstrap, or verified final account charges. See the [verification ledger](docs/verification.md).

These are course-based practice exercises. The separate [Resilient AWS CloudOps Web Service](https://github.com/devgarza-ai/aws-resilient-cloudops-service) contains the console-built portfolio project and its measured recovery evidence.

## Automation

The [Terraform checks workflow](.github/workflows/terraform-checks.yml) runs repository checks, formatting checks, backend-free initialization, and validation, plus mocked input-variable plan tests and provider-free reinforcement plan tests. It uses read-only repository permissions and does not request AWS credentials. The workflow's action versions are pinned to reviewed commits.

## Repository guide

| Path | Purpose |
| --- | --- |
| [docs/workflow.md](docs/workflow.md) | State ownership, initialization, reviewed plans, verification, teardown |
| [docs/learning-map.md](docs/learning-map.md) | Concepts practiced and how the exercises connect |
| [docs/verification.md](docs/verification.md) | Learner-reported results, observed evidence, and automated checks |
| [docs/review-notes.md](docs/review-notes.md) | Changes made while preparing the practice repository |
| [docs/source-map.md](docs/source-map.md) | Mapping from uploaded files to their documented exercise |
| [scripts/check_repository.py](scripts/check_repository.py) | Repository structure, local links, and publication checks |
| [ATTRIBUTION.md](ATTRIBUTION.md) | Course provenance and implementation context |

## Related portfolio

[Cloud engineering foundations](https://github.com/devgarza-ai/git-practice) · [AWS Cloud Labs](https://github.com/devgarza-ai/aws-cloud-labs) · [Python Cloud Resource Lab](https://github.com/devgarza-ai/python-cloud-resource-lab) · [Resilient AWS CloudOps Web Service](https://github.com/devgarza-ai/aws-resilient-cloudops-service)

## Ownership

Ivan Garza typed and adapted the course exercises while learning Terraform, and manually typed the Pestech preview and local reinforcement configurations during guided practice. The reinforcement READMEs identify reconstructed or adapted files and maintainer-authored tests. Repository organization, documentation, validation automation, website assets, the preview deployment helper, and the maintenance changes described in the review notes were prepared with AI assistance. Demonstrated outcomes are distinguished from planned work and professional employment experience.

[GitHub](https://github.com/devgarza-ai) · [LinkedIn](https://www.linkedin.com/in/ivan-garza-cloud/)
