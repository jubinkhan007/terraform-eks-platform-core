# terraform-eks-platform-core

[![Terraform](https://img.shields.io/badge/terraform-%235835CC.svg?style=for-the-badge&logo=terraform&logoColor=white)](https://www.terraform.io/)
[![Kubernetes](https://img.shields.io/badge/kubernetes-%23326ce5.svg?style=for-the-badge&logo=kubernetes&logoColor=white)](https://kubernetes.io/)
[![AWS](https://img.shields.io/badge/AWS-%23FF9900.svg?style=for-the-badge&logo=amazon-aws&logoColor=white)](https://aws.amazon.com/)

**Enterprise-grade Kubernetes platform on AWS using Terraform with security, scaling, governance, observability, and disaster recovery baked in.**

This project is designed as a production-ready internal platform (IDP) core, following real-world enterprise standards.

---

## 🏗️ High-Level Architecture

The platform architecture focuses on high availability, security isolation, and automated operations.

- **Networking**: Multi-AZ VPC with private subnets for all worker nodes, hardened NACLs, and VPC Endpoints for S3, STS, and ECR.
- **Compute**: EKS with Managed Node Groups (baseline) and **Karpenter** for dynamic, high-performance autoscaling (Spot/On-Demand mix).
- **Identity**: IRSA (IAM Roles for Service Accounts) for least-privileged pod-level access.
- **Security**: OPA Gatekeeper for policy enforcement and Pod Security Standards.
- **Secrets**: AWS Secrets Manager integrated via External Secrets Operator (ESO).
- **Observability**: Full Prometheus + Grafana + Loki stack for metrics and logging.
- **Backup**: Velero with S3 backend for automated disaster recovery.

---

## 📂 Repository Structure

```text
terraform-eks-platform-core/
├── modules/              # Reusable Terraform modules
│   ├── networking/       # VPC, Subnets, NAT, Endpoints
│   ├── eks/              # EKS Cluster & Node Groups
│   ├── iam/              # IRSA roles and policies
│   ├── karpenter/        # Karpenter autoscaler setup
│   ├── addons/           # Helm-based platform addons (ALB, DNS)
│   ├── monitoring/       # Prometheus, Grafana, Loki
│   ├── security/         # OPA Gatekeeper & Secrets Manager
│   └── backup/           # Velero DR configuration
├── environments/         # Environment-specific deployments
│   ├── dev/              # Development environment
│   ├── staging/          # Staging environment
│   └── prod/             # Production (Highly Available)
├── docs/                 # Detailed platform documentation
│   ├── architecture.md   # Topology & Traffic flow
│   ├── security.md       # Threat model & IAM strategy
│   ├── scaling.md        # Karpenter & HPA strategy
│   └── dr-plan.md        # Backup & Restore procedures
└── README.md             # You are here
```

---

## 🚀 Getting Started

### Prerequisites
- AWS CLI configured with appropriate permissions.
- Terraform >= 1.0.
- Kubectl.
- Helm.

### Deployment (Example: Dev)
1. Navigate to the environment directory:
   ```bash
   cd environments/dev
   ```
2. Initialize Terraform:
   ```bash
   terraform init
   ```
3. Plan and Apply:
   ```bash
   terraform plan
   terraform apply
   ```
4. Update Kubeconfig:
   ```bash
   aws eks update-kubeconfig --region us-east-1 --name dev-eks-cluster
   ```

---

## 🛡️ Security & Hardening

- **No Public Nodes**: All worker nodes reside in private subnets.
- **EBS Encryption**: All node volumes are encrypted via KMS using AWS Launch Templates.
- **Zero Static Credentials**: All service integrations use OIDC-bound IAM roles (IRSA).
- **Policy Enforcement**: OPA Gatekeeper blocks privileged containers and requires resource limits.

---

## 📈 Observability

Access the monitoring stack once deployed:
- **Grafana**: `kubectl port-forward svc/prometheus-grafana 3000:80 -n monitoring`
- **Prometheus**: `kubectl port-forward svc/prometheus-kube-prometheus-prometheus 9090:9090 -n monitoring`

---

## 🆘 Support & Documentation

For detailed guides, please refer to the [docs/](docs/) directory.

- [Architecture Overview](docs/architecture.md)
- [Security Hardening](docs/security.md)
- [Autoscaling Guide](docs/scaling.md)
- [Disaster Recovery Plan](docs/dr-plan.md)
