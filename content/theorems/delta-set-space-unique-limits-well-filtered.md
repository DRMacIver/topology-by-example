---
name: '$\Delta$-spaces with unique sequential limits are well-filtered'
kind: implication
hypotheses: [unique-sequential-limits, delta-set-space]
conclusion: well-filtered
status: lean
lean: TopologyByExample.CompactRefinements.filtered
lean_proof: >-
  @TopologyByExample.CompactRefinements.filtered X t h1 h2
---
## Statement

Every [$\Delta$-space](../properties/delta-set-space.md) with
[unique sequential limits](../properties/unique-sequential-limits.md)
is [well-filtered](../properties/well-filtered.md).

## Proof

By the [intersection criterion](unique-limits-filtered-intersection.md)
it suffices to show that every subspace with at least two points has
a sequence of nonempty relatively open sets with empty intersection.

A finite subspace is discrete by the
[$T_1$ property](unique-sequential-limits-implies-t1.md), so alternate
between two singletons. In an infinite subspace choose distinct points
$x_n$. Apply the $\Delta$ property to the tails $\{x_i:i\ge n\}$.
Intersect the resulting open expansions with the subspace.
They still contain the tails and have empty intersection.
$\blacksquare$
