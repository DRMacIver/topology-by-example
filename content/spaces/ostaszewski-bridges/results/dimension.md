---
name: Covering dimension two
status: lean
lean: TopologyByExample.HalfLineBridges.Example.dimension
---
## Statement

Ostaszewski’s space with two circles has covering dimension exactly
two, although every point has an open neighbourhood homeomorphic to
an open interval.

## Proof

The [three neighbourhoods at the two poles and a nonisolated centre](../dim-at-most-one.md)
give the lower bound.

For the upper bound, any two disjoint closed subsets of the centre
space can be separated by a clopen set. Indeed, by
[the closed-set dichotomy](../../ostaszewski-space/results/closed.md)
one of the two is compact, since two sets with countable complements
in an uncountable space must intersect. Cover that compact set by
finitely many clopen sets missing the other, using zero-dimensionality,
and take their union.

It follows that the centres have covering dimension at most zero.
For a finite open cover, split off a clopen set inside the first
member containing all points outside the union of the other members.
Repeat on the clopen remainder to get a disjoint open shrinking.
The [upper bound for the two-circle construction](../../../theorems/two-circle-dimension-bound.md)
now gives covering dimension at most two. $\blacksquare$
