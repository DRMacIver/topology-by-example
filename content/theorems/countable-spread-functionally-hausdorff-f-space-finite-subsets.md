---
name: Countably compact subsets of functionally Hausdorff F-spaces of countable spread
kind: general
concerns:
  properties: [countably-compact, functionally-hausdorff, f-space, countable-spread]
status: lean
lean: TopologyByExample.ExtremalTree.finite_of_spread
---
## Statement

Every [countably compact](../properties/countably-compact.md) subset
of a [functionally Hausdorff](../properties/functionally-hausdorff.md)
[F-space](../properties/f-space.md) of [countable spread](../properties/countable-spread.md)
is finite.

## Proof

An infinite countably compact subset contains a
[sequence whose disjoint parts have disjoint closures](functionally-hausdorff-f-space-separated-sequence.md).
It therefore contains a [discrete subspace of size continuum](discrete-continuum-with-small-subsets-separated.md),
contrary to countable spread. $\blacksquare$
