---
name: Perfect normality passes from an Alexandroff duplicate to its space
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.perfectly-normal, arg1.perfectly-normal]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.perfectlyNormalSpace_of_duplicate
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[perfectly normal](../properties/perfectly-normal.md), then $X$ is perfectly normal.

## Proof

The inner copy $i[X]$ is a closed subspace of $D(X)$ homeomorphic to $X$. Normality passes
to closed subspaces, and for any closed set $F \subseteq X$, the image $i[F]$ is closed in
$D(X)$ and therefore a $G_\delta$ set in $D(X)$; its preimage $F = i^{-1}(i[F])$ is a
$G_\delta$ set in $X$. $\blacksquare$
