---
name: Artinian spaces of dimension at most one have torsion-free fundamental groups
kind: implication
hypotheses: [artinian, dim-at-most-one]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.ArtinianSpace.torsionFree_fundamentalGroup
---
## Statement

Every [Artinian](../properties/artinian.md) space of
[covering dimension at most one](../properties/dim-at-most-one.md)
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Each fundamental group is [free](artinian-dimension-one-free-fundamental-groups.md).
A nonidentity element of a free group is conjugate to a nonempty
cyclically reduced word. Repeating the word any positive number of
times produces no cancellation, so the element has infinite order.
$\blacksquare$
