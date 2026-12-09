# terraform-modules

Terraform modules used by LoanBud infrastructure.

- `terraform-aws-static-website`: S3 + CloudFront static site. A response headers policy can be set per ordered cache behaviour.
- `terraform-aws-s3`: S3 bucket, used by the static website module.

The modules below are unchanged copies of the external registry versions LoanBud ran before. Only their nested module sources point at sibling directories here.

- `terraform-aws-eks-cluster`: EKS cluster, with its node group, Fargate profile, EFS and logging sub-modules.
- `terraform-aws-eks-cloudwatch-logging-fargate`: CloudWatch logging for Fargate pods.
- `terraform-aws-eks-datadog-rbac`: Kubernetes RBAC for the Datadog agent.
- `terraform-aws-eks-efs`: EFS file system and CSI driver for EKS.
- `terraform-aws-eks-fargate-profile`: EKS Fargate profile.
- `terraform-aws-eks-managed-node-group`: EKS managed node group.
- `terraform-aws-eks-service`: IAM role, service account and namespace wiring for a service on EKS.
- `terraform-aws-helm-aws-lb-controller`: AWS Load Balancer Controller Helm release and its IAM role.
- `terraform-aws-helm-datadog`: Datadog agent Helm release for EKS.
- `terraform-kubernetes-helm-reloader`: Reloader Helm release.
- `terraform-aws-vpc`: VPC, subnets and NAT.
- `terraform-aws-security-group`: Security group.
- `terraform-aws-rds`: RDS instance.
- `terraform-aws-elasticache`: ElastiCache cluster.
- `terraform-aws-sqs`: SQS queue with dead-letter queue.
- `terraform-aws-ecr`: ECR repository. Changed here: optional `tagged_keep_rules` for per tag pattern retention (default: none, so the policy is unchanged).
- `terraform-datadog-aws-integration`: Datadog AWS integration.
- `terraform-datadog-aws-monitor`: Datadog monitors for AWS services.
- `terraform-datadog-monitors`: Generic Datadog monitors, used by the other monitor modules.
- `terraform-datadog-mono-monitor`: Standalone Datadog monitors (HTTP checks, Kubernetes).
- `terraform-datadog-notification-rules`: Datadog notification rules.
- `terraform-datadog-service-monitor`: Datadog monitors for services.
- `terraform-aws-health-notification`: AWS Health events to Slack, email or SNS.
- `terraform-aws-acm`: ACM certificate with Route53 DNS validation.
- `terraform-aws-route53`: Route53 zone and records.
- `terraform-aws-amplify`: Amplify app, branches and domain.
- `terraform-aws-openvpn`: OpenVPN server for VPC access.
- `terraform-github-actions`: GitHub Actions secrets and variables for a repository.
- `terraform-github-action-secrets`: GitHub Actions secrets.
- `terraform-github-action-variables`: GitHub Actions variables.
- `terraform-aws-github-oidc`: GitHub OIDC provider and IAM role for GitHub Actions.
- `terraform-aws-oidc-provider`: IAM OIDC identity provider.
- `terraform-aws-eks-access-entry`: EKS access entries.
- `terraform-aws-helm-argocd`: Argo CD Helm release, with an argocd-project sub-module.

Consume a module by commit SHA, not by tag or branch:

```hcl
source = "git::https://github.com/loanbud-hq/terraform-modules.git//terraform-aws-static-website?ref=<commit sha>"
```

Changes go through a pull request. This repository is public: never commit account ids, ARNs, domains, keys or any other environment detail.
