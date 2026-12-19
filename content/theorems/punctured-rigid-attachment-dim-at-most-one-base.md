---
name: Dimension of the base of a punctured rigid attachment
kind: transfer
operator: punctured-rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.dim-at-most-one
  - arg1.dim-at-most-one
status: lean
lean: TopologyByExample.PuncturedRigidAttachmentOp.dimAtMostOne_transfer_base
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal N(K)$ be its [punctured rigid attachment](../operators/punctured-rigid-attachment.md). If $\mathcal N(K)$ has [covering dimension at most one](../properties/dim-at-most-one.md), so has $K$.

## Proof

$K \times \{0\}$ is a retract of $\mathcal N(K)$, hence a closed copy of $K$ in
it, and covering dimension does not increase on closed subspaces. $\blacksquare$
