---
name: "Rigid attachments and compactness"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~arg1.compact
  - result.compact
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.compact
  - arg1.compact
status: lean
lean: TopologyByExample.RigidAttachmentOp.compact_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is [compact](../properties/compact.md) if and only if $K$ is.

## Proof

The copy $K \times \{0\}$ of $K$ is closed in $\mathcal R(K)$, so if $\mathcal R(K)$ is compact so is $K$. Conversely $\mathcal R(K)$ is closed in $K \times [0,1]^{\mathbb N}$, which is compact when $K$ is. $\blacksquare$
