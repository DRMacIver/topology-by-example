---
name: "Rigid attachments and dimension: covering dimension at most one"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.dim-at-most-one
  - arg1.dim-at-most-one
status: lean
lean: TopologyByExample.RigidAttachmentOp.dimAtMostOne_transfer_base
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). If $\mathcal R(K)$ has [covering dimension at most one](../properties/dim-at-most-one.md), so has $K$.

## Proof

The property passes to closed subspaces, and $K \times \{0\}$ is closed in $\mathcal R(K)$. $\blacksquare$
