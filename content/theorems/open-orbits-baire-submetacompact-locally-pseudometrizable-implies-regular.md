---
name: Regularity of locally pseudometrizable submetacompact Baire spaces with open orbits
kind: implication
hypotheses: [open-orbits, locally-pseudometrizable, baire, submetacompact]
conclusion: regular
status: lean
lean: TopologyByExample.OrbitRefinements.regular_of_baire
---
## Statement

Every [locally pseudometrizable](../properties/locally-pseudometrizable.md)
[submetacompact](../properties/submetacompact.md)
[Baire space](../properties/baire.md) with
[open homeomorphism orbits](../properties/open-orbits.md) is
[regular](../properties/regular.md).

## Proof

Each point has a pseudometrizable neighbourhood, which is
[regular](pseudometrizable-implies-regular.md). The
[open refinements supplied by the Baire property and submetacompactness](open-orbits-baire-submetacompact-refinement.md)
therefore give [regularity of the whole space](orbit-refinement-local-regularity.md).
$\blacksquare$
