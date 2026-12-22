---
name: Punctured rigid attachments of countable-dimensional spaces
kind: transfer
operator: punctured-rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~arg1.countable-dimensional
  - result.countable-dimensional
status: lean
lean: TopologyByExample.PuncturedRigidAttachmentOp.countableDimensional_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal N(K)$ be its [punctured rigid attachment](../operators/punctured-rigid-attachment.md). If $K$ is [countable-dimensional](../properties/countable-dimensional.md), so is $\mathcal N(K)$.

## Proof

$\mathcal R(K)$ is
[countable-dimensional](rigid-attachment-countable-dimensional.md). If it is the
union of the zero-dimensional sets $Z_m$, then $\mathcal N(K)$ is the union of the
sets $Z_m \cap \mathcal N(K)$, which are zero-dimensional. $\blacksquare$
