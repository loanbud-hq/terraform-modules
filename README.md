# terraform-modules

Terraform modules used by LoanBud infrastructure.

- `terraform-aws-static-website`: S3 + CloudFront static site. A response headers policy can be set per ordered cache behaviour.
- `terraform-aws-s3`: S3 bucket, used by the static website module.

Consume a module by commit SHA, not by tag or branch:

```hcl
source = "git::https://github.com/loanbud-hq/terraform-modules.git//terraform-aws-static-website?ref=<commit sha>"
```

Changes go through a pull request. This repository is public: never commit account ids, ARNs, domains, keys or any other environment detail.
