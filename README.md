# agenticops-terraform-sandbox

A throwaway Terraform module used to exercise
[agenticops](https://github.com/platform-cortex/agenticops) code review.

`main` holds a small, clean AWS module: a versioned, KMS-encrypted data
bucket with public access blocked, and an optional access-logs bucket.

Pull requests against `main` add code with **deliberate defects** (security,
correctness and convention problems) for agenticops to find. They are never
meant to be merged, and nothing here is applied to a real account.

Read this in Portuguese: [README.pt-BR.md](README.pt-BR.md).
