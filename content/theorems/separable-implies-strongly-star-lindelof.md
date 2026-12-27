---
name: 'Separable spaces are strongly star-Lindelöf'
kind: implication
hypotheses: [separable]
conclusion: strongly-star-lindelof
status: lean
lean: TopologyByExample.StarCover.StronglyStarLindelof.of_separable
---
## Statement

Every [separable](../properties/separable.md) space
is [strongly star-Lindelöf](../properties/strongly-star-lindelof.md).

## Proof

A countable dense set meets every nonempty member of any open cover.
Its star therefore contains every point of the space. $\blacksquare$
