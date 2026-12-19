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

*Only if.* Local compactness passes to closed subspaces, and $K \times \{0\}$,
being a retract, is closed in $\mathcal R(K)$.

*If.* Let $(k, z) \in \mathcal R(K)$ and let $C$ be a compact neighbourhood of
$k$ in $K$. The set $(C \times [0, 1]^{\mathbb N}) \cap \mathcal R(K)$ is a
neighbourhood of $(k, z)$, and it is compact because $\mathcal R(K)$ is
[closed](../operators/rigid-attachment.md) in $K \times [0, 1]^{\mathbb N}$. In a
Hausdorff space in which every point has a compact neighbourhood, every point
has a base of compact neighbourhoods. $\blacksquare$
