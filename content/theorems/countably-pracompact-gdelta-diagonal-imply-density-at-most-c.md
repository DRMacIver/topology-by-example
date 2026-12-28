---
name: Density of countably pracompact spaces with a Gδ diagonal
kind: implication
hypotheses: [countably-pracompact, gdelta-diagonal]
conclusion: density-at-most-c
status: lean
lean: TopologyByExample.CountablyPracompactSpace.density_of_gdeltaDiagonal
---
## Statement

Every [countably pracompact](../properties/countably-pracompact.md)
space with a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md)
has [density at most $\mathfrak c$](../properties/density-at-most-c.md).

## Proof

Choose a dense subset all of whose sequences have cluster points in
the space. Such a subset has
[at most $\mathfrak c$ points](gdelta-diagonal-cluster-set-bound.md).
$\blacksquare$
