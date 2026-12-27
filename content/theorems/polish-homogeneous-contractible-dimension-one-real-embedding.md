---
name: Embedding homogeneous contractible Polish curves in the line
kind: implication
hypotheses: [homogeneous, contractible, completely-metrizable, separable, dim-at-most-one]
conclusion: embeddable-in-real-line
status: lean
lean: TopologyByExample.PolishSpaces.embeddableInRealLine_of_contractible_dimAtMostOne
---
## Statement

A [homogeneous](../properties/homogeneous.md)
[contractible](../properties/contractible.md) [Polish space](../properties/polish.md)
of [covering dimension at most one](../properties/dim-at-most-one.md)
[embeds in the real line](../properties/embeddable-in-real-line.md).

## Proof

A singleton embeds as the origin. Otherwise the space is nondegenerate,
since contractibility supplies a point. A Polish space is second countable,
normal, Hausdorff and Baire, so the space is
[homeomorphic to the line](homogeneous-contractible-dimension-one-line-characterisation.md).
$\blacksquare$
