---
name: Countably compact subsets of normal Hausdorff F-spaces of countable tightness
kind: general
concerns:
  properties: [countably-compact, normal, t2, f-space, countable-tightness]
status: lean
lean: TopologyByExample.ExtremalTree.finite_of_tight
---
## Statement

Every [countably compact](../properties/countably-compact.md) subset of
a [normal](../properties/normal.md) Hausdorff [F-space](../properties/f-space.md)
of [countable tightness](../properties/countable-tightness.md) is finite.

## Proof

A normal Hausdorff space is functionally Hausdorff. An infinite countably
compact subset would therefore contain a [sequence whose disjoint parts
have disjoint closures](functionally-hausdorff-f-space-separated-sequence.md).

Its closure in the ambient space would contain a
[family indexed by all subsets of $\mathbb N$](discrete-continuum-with-small-subsets-separated.md)
whose disjoint countable parts have disjoint closures, since
$\aleph_0<\mathfrak p$. This contradicts the
[bound for normal spaces of countable tightness](normal-countable-tightness-powerset-bound.md).
$\blacksquare$
