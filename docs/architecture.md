# Platform Architecture

## Overview
The `terraform-eks-platform-core` is an enterprise-grade Kubernetes platform built on AWS.

## Network Topology
```mermaid
graph TD
    subgraph "VPC (3 AZs)"
        subgraph "Public Subnets"
            ALB["AWS Application Load Balancer"]
        end
        subgraph "Private Subnets"
            EKS["EKS Control Plane"]
            Nodes["Managed Node Groups / Karpenter Nodes"]
        end
    end
    Internet --> ALB
    ALB --> Nodes
    Nodes --> EKS
    Nodes --> S3["S3 (VPC Endpoint)"]
    Nodes --> ECR["ECR (VPC Endpoint)"]
```

## Traffic Flow
1. **Ingress**: External traffic enters via AWS ALB (managed by AWS LB Controller).
2. **Internal**: ALB routes traffic to Pods on worker nodes in private subnets.
3. **Egress**: Worker nodes access the internet via a NAT Gateway (1 per VPC in this baseline).
4. **AWS Services**: Critical services (S3, STS, ECR) are accessed via VPC Endpoints for security and cost.

## Components
- **EKS**: Managed Kubernetes.
- **Karpenter**: Just-in-time node provisioning.
- **IRSA**: Fine-grained IAM roles for pod-level security.
