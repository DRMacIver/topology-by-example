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

Let $\mathcal R(K) = \bigcup_m Z_m$ with each $Z_m$ zero-dimensional. The sets
$Z_m \cap (K \times \{0\})$ are zero-dimensional and cover $K \times \{0\}$,
which is a copy of $K$. $\blacksquare$
