---
name: 'Dimension of a door space with commuting homeomorphisms'
kind: implication
hypotheses: [door, abelian-homeomorphism-group]
conclusion: dim-at-most-one
status: lean
lean: TopologyByExample.DoorSpace.dimension
---
## Statement

A [door space](../properties/door.md) with
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
has [dimension at most one](../properties/dim-at-most-one.md).

## Proof

The space is [finite](door-abelian-homeo-implies-finite.md) and
[$T_0$](door-implies-t0.md). Order its points so that open sets are
upward closed. Each point lies above at most two minimal points. Indeed,
three distinct minimal points with a common upper bound would all be
nonisolated and have closed singletons. Two
[transpositions](door-transpositions.md) sharing just one of the three
points would then be noncommuting homeomorphisms.

To shrink an open cover, assign each minimal point to a member containing
it and replace each member by the union of the principal upper sets
assigned to it. These smaller open sets still cover, since every point
lies above a minimal point. No point belongs to more than two of them.
$\blacksquare$
