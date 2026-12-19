---
name: "Rigid attachments and local compactness"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~arg1.locally-compact
  - result.locally-compact
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.locally-compact
  - arg1.locally-compact
status: lean
lean: TopologyByExample.RigidAttachmentOp.locallyCompact_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is [locally compact](../properties/locally-compact.md) if and only if $K$ is.

## Proof

Local compactness passes to the closed subspace $K \times \{0\}$. Conversely, if $C$ is a compact neighbourhood of $k$ in $K$, then $(C \times [0,1]^{\mathbb N}) \cap \mathcal R(K)$ is a compact neighbourhood of every point $(k, z)$ of $\mathcal R(K)$, since $\mathcal R(K)$ is closed in $K \times [0,1]^{\mathbb N}$. $\blacksquare$
