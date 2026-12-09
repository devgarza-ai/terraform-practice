# Attribution and Implementation Context

These exercises were typed and adapted by Ivan Garza while following **Terraform: The Complete Guide from Beginner to Expert**, taught by **Lauro Fialho Müller**.

- [Course](https://www.udemy.com/course/mastering-terraform-beginner-to-expert/)
- [Instructor's companion repository](https://github.com/lm-academy/terraform-course)

This repository publishes the learner-supplied exercise files with organization, documentation, and maintenance changes described in the [review notes](docs/review-notes.md). It is not a mirror of the complete course, a redistribution of course videos, or an official HashiCorp or AWS project. Course-based work is identified as such rather than presented as an independently designed production system.

Repository preparation and validation automation were developed with AI assistance. The [source map](docs/source-map.md) identifies the supplied material, and the [verification ledger](docs/verification.md) distinguishes observations, learner reports, and configuration-only checks.

## Applied project: Pestech preview

The [Pestech preview](projects/pestech-preview/README.md) is a separate guided applied project for a temporary family-business website review. Ivan Garza manually typed its Terraform configuration in WSL, then applied it and verified the live result. Its supplied deployment evidence is recorded separately from course exercise checks. Website assets, the Python SSM helper, architecture artwork, and project documentation were prepared with AI assistance. The learner-uploaded Terraform source is published with canonical filenames and formatting-only normalization; resource attribute values and the original provider lock bytes are preserved in the import record.

## Guided foundations reinforcement

The two [reinforcement exercises](reinforcement/README.md) are separate local guided labs typed by Ivan Garza. They are not reproduced course lessons. The maintained sources reflect supplied editor and terminal evidence; the naming module's corrected child output is reconstructed to match the observed plan. AI assistance covers guidance, source transcription or reconstruction, documentation, and plan-only regression tests.

## Technical references

- [Terraform core workflow](https://developer.hashicorp.com/terraform/intro/core-workflow)
- [Terraform provider requirements](https://developer.hashicorp.com/terraform/language/providers/requirements)
- [Terraform state purpose](https://developer.hashicorp.com/terraform/language/state/purpose)
- [Terraform S3 backend](https://developer.hashicorp.com/terraform/language/backend/s3)
- [Terraform explicit dependencies](https://developer.hashicorp.com/terraform/language/meta-arguments/depends_on)
- [Terraform lifecycle rules](https://developer.hashicorp.com/terraform/language/meta-arguments/lifecycle)
- [Terraform data sources](https://developer.hashicorp.com/terraform/language/data-sources)
- [AWS provider AMI lookup](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/ami)
- [AWS provider VPC lookup](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/vpc)
- [AWS provider IAM policy document](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document)
- [S3 website endpoints](https://docs.aws.amazon.com/AmazonS3/latest/userguide/WebsiteEndpoints.html)
- [S3 Block Public Access](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-control-block-public-access.html)

Input-variable guardrail tests were added during repository preparation. They are maintainer-authored checks of the supplied practice configuration, not independently authored learner test results.
