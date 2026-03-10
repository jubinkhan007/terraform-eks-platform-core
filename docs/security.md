# Security Strategy

## Threat Model & Hardening
- **Private Nodes**: All worker nodes reside in private subnets with no public IP addresses.
- **Hardened SGs**: Security groups are restricted to necessary traffic only.
- **EBS Encryption**: All node volumes are encrypted via KMS using AWS Launch Templates.

## IAM Strategy (IRSA)
We use **IAM Roles for Service Accounts (IRSA)** to avoid static credentials.
- **ALB Controller**: Permission to manage ELB/WAF only.
- **ExternalDNS**: Permission to manage Route53 only.
- **Karpenter**: Permission to manage EC2 instances only.
- **External Secrets**: Permission to read from Secrets Manager only.

## Secret Handling
1. Secrets are stored in **AWS Secrets Manager**.
2. **External Secrets Operator (ESO)** syncs them into Kubernetes `Secret` objects.
3. No secrets are stored in Git.

## Governance
- **OPA Gatekeeper**: Enforces policies like mandatory labels, resource limits, and blocking privileged containers.
- **Pod Security Standards**: Baseline/Restricted profiles enforced via Gatekeeper.
