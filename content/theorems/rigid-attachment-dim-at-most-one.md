---
name: "Rigid attachments of spaces of dimension at most one"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~arg1.dim-at-most-one
  - result.dim-at-most-one
status: lean
lean: TopologyByExample.RigidAttachmentOp.dimAtMostOne_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). If $K$ has [covering dimension at most one](../properties/dim-at-most-one.md), so has $\mathcal R(K)$.

## Proof

$\mathcal R(K)$ is the union of the countably many closed sets $K \times \{0\}$ and $\{d_n\} \times T_n$, each of covering dimension at most one (the branches $T_n$ are subcontinua of a dendrite of dimension one). $\mathcal R(K)$ is metrizable, hence normal, and in a normal space the covering dimension of a countable union of closed subspaces is at most the supremum of their dimensions (countable sum theorem). $\blacksquare$
