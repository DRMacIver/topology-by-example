---
name: Nonempty completely normal Artinian spaces admit H-space structures
kind: implication
hypotheses: [artinian, completely-normal, ~empty-space-property]
conclusion: h-space
status: lean
lean: TopologyByExample.PointedContractions.admitsHSpace_of_artinian
---
## Statement

Every [nonempty](../properties/empty-space-property.md)
[completely normal](../properties/completely-normal.md)
[Artinian space](../properties/artinian.md) admits an
[H-space structure](../properties/h-space.md).

## Proof

Choose a point $e$ and let $C$ be its connected component.
The space is [Alexandrov](artinian-implies-alexandrov.md), hence
[locally path connected](alexandrov-implies-locally-path-connected.md)
and [locally connected](locally-path-connected-implies-locally-connected.md).
Thus $C$ is [open](locally-connected-implies-open-components.md) as well
as closed. The space is a normal [P-space](alexandrov-implies-p-space.md),
so [$C$ is ultraconnected](normal-p-space-ultraconnected-components.md).

The component inherits [the Artinian property](subspace-artinian.md)
and [complete normality](../properties/completely-normal.md).
It therefore has a
[contraction fixing $e$](artinian-completely-normal-ultraconnected-pointed-contractions.md).
This [pointed contraction of a clopen subspace](clopen-pointed-contraction-h-space.md)
gives the whole space an H-space structure. $\blacksquare$
