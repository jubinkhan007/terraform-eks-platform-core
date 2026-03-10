# Autoscaling Strategy

## Node Scaling
The platform uses **Karpenter** as the primary autoscaler.

### Why Karpenter?
- **Speed**: Provisions nodes in seconds compared to minutes for Cluster Autoscaler.
- **Efficiency**: Selects the best instance type based on pod requests (bin-packing).
- **Consolidation**: Automatically terminates underutilized nodes to save costs.

### Spot Strategy
- Karpenter is configured to use a mix of **Spot** and **On-Demand** instances.
- High-priority system workloads run on On-Demand baseline nodes (Managed Node Group).

## Pod Scaling
- **Horizontal Pod Autoscaler (HPA)**: Scales pods based on CPU/Memory metrics provided by the Metrics Server (part of Prometheus stack).
