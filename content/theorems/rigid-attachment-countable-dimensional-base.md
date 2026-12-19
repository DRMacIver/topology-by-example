---
name: "Rigid attachments and dimension: countable-dimensional"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.countable-dimensional
  - arg1.countable-dimensional
status: lean
lean: TopologyByExample.RigidAttachmentOp.countableDimensional_transfer_base
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). If $\mathcal R(K)$ is [countable-dimensional](../properties/countable-dimensional.md), so is $K$.

## Proof

The property passes to closed subspaces, and $K \times \{0\}$ is closed in $\mathcal R(K)$. $\blacksquare$
