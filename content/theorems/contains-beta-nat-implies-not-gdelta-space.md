---
name: $G_\delta$ spaces omit $\beta\mathbb N$
kind: implication
hypotheses: [contains-beta-nat]
conclusion: ~gdelta-space
status: lean
lean: TopologyByExample.ContainsBetaNat.not_gdelta
---
## Statement

A space [containing a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md) cannot have [every closed set a $G_\delta$](../properties/gdelta-space.md).

## Proof

This property passes to subspaces, since a closed set of a subspace is
the intersection with a closed set of the whole space. In the embedded
copy each singleton is closed, but [some singleton is not a $G_\delta$](contains-beta-nat-implies-not-gdelta-points.md). $\blacksquare$
