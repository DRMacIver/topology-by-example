---
name: Baire submetacompact locally Hausdorff spaces with open orbits are Hausdorff
kind: implication
hypotheses: [open-orbits, baire, submetacompact, locally-hausdorff]
conclusion: t2
status: lean
lean: TopologyByExample.OrbitRefinements.t2_of_baire
---
## Statement

A [Baire](../properties/baire.md)
[submetacompact](../properties/submetacompact.md)
[locally Hausdorff](../properties/locally-hausdorff.md) space with
[open homeomorphism orbits](../properties/open-orbits.md)
is [Hausdorff](../properties/t2.md).

## Proof

Every orbit contains a point at which some
[refinement of the cover by open Hausdorff subspaces](open-orbits-baire-submetacompact-refinement.md)
has locally constant finite membership. Thus
[Hausdorff neighbourhoods suffice](orbit-refinement-hausdorff.md). $\blacksquare$
