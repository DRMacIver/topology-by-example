---
name: Countable tightness on a normal countably compact subspace of an F-space
kind: general
concerns:
  properties: [countably-compact, normal, functionally-hausdorff, f-space, countable-tightness]
status: lean
lean: TopologyByExample.ExtremalTree.finite_of_tight_subspace
---
## Statement

Let $K$ be a [countably compact](../properties/countably-compact.md)
subspace of a [functionally Hausdorff](../properties/functionally-hausdorff.md)
[F-space](../properties/f-space.md). If $K$ is [normal](../properties/normal.md)
and has [countable tightness](../properties/countable-tightness.md),
then $K$ is finite.

## Proof

If $K$ were infinite, take a [sequence in $K$ whose disjoint parts have
disjoint closures](functionally-hausdorff-f-space-separated-sequence.md) in
the ambient space. The same disjointness holds for closures in $K$.
Working in $K$, the [discrete continuum construction](discrete-continuum-with-small-subsets-separated.md)
now gives a family in the closure of this sequence indexed by all subsets
of $\mathbb N$ whose disjoint countable parts have disjoint closures, since $\aleph_0<\mathfrak p$.
This contradicts the [bound from normality and countable tightness](normal-countable-tightness-powerset-bound.md).
$\blacksquare$
