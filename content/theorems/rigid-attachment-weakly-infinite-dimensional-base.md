---
name: "Rigid attachments and dimension: weakly infinite-dimensional"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.weakly-infinite-dimensional
  - arg1.weakly-infinite-dimensional
status: lean
lean: TopologyByExample.RigidAttachmentOp.weaklyInfiniteDimensional_transfer_base
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). If $\mathcal R(K)$ is [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md), so is $K$.

## Proof

$K \times \{0\}$ is a closed copy of $K$ in $\mathcal R(K)$, and weak
infinite-dimensionality passes to a closed subspace $F$: disjoint closed subsets
of $F$ are closed in the whole space, and if $L$ is a partition between them
there, then $L \cap F$ is a partition between them in $F$. So partitions with
empty intersection in $\mathcal R(K)$ restrict to partitions with empty
intersection in $F$. $\blacksquare$
