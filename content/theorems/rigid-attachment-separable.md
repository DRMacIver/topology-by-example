---
name: "Rigid attachments are separable"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - result.separable
status: lean
lean: TopologyByExample.RigidAttachmentOp.separable_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is [separable](../properties/separable.md).

## Proof

A separable metrizable space is second countable, so $K$ is second countable,
and therefore so are $K \times [0, 1]^{\mathbb N}$ and its subspace
$\mathcal R(K)$. A second-countable space is separable. $\blacksquare$
