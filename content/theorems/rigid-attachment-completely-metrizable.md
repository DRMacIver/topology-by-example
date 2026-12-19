---
name: "Rigid attachments of completely metrizable spaces"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~arg1.completely-metrizable
  - result.completely-metrizable
status: lean
lean: TopologyByExample.RigidAttachmentOp.completelyMetrizable_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). If $K$ is [completely metrizable](../properties/completely-metrizable.md), so is $\mathcal R(K)$.

## Proof

$\mathcal R(K)$ is closed in the completely metrizable space $K \times [0,1]^{\mathbb N}$. $\blacksquare$
