---
name: Weak infinite-dimensionality of the base of a punctured rigid attachment
kind: transfer
operator: punctured-rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.weakly-infinite-dimensional
  - arg1.weakly-infinite-dimensional
status: lean
lean: TopologyByExample.PuncturedRigidAttachmentOp.weaklyInfiniteDimensional_transfer_base
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal N(K)$ be its [punctured rigid attachment](../operators/punctured-rigid-attachment.md). If $\mathcal N(K)$ is [weakly infinite dimensional](../properties/weakly-infinite-dimensional.md), so is $K$.

## Proof

$K$ is homeomorphic to a closed subspace of $\mathcal N(K)$, and weak infinite-dimensionality passes to closed subspaces. $\blacksquare$
