---
name: "Rigid attachments of countable-dimensional spaces"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~arg1.countable-dimensional
  - result.countable-dimensional
status: lean
lean: TopologyByExample.RigidAttachmentOp.countableDimensional_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). If $K$ is [countable-dimensional](../properties/countable-dimensional.md), so is $\mathcal R(K)$.

## Proof

$K$ is a countable union of zero-dimensional subspaces. Each branch $T_n$ is the
union of [two zero-dimensional subspaces](rigid-attachment-dim-at-most-one.md).
Carrying these into $K \times \{0\}$ and the sets $\{d_n\} \times T_n$ gives
countably many zero-dimensional subspaces that cover $\mathcal R(K)$.
$\blacksquare$
