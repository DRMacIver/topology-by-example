---
name: Regularity of locally pseudometrizable paracompact spaces with open orbits
kind: implication
hypotheses: [open-orbits, locally-pseudometrizable, paracompact]
conclusion: regular
status: lean
lean: TopologyByExample.OrbitRefinements.regular_of_paracompact
---
## Statement

Every [locally pseudometrizable](../properties/locally-pseudometrizable.md)
[paracompact](../properties/paracompact.md) space with
[open homeomorphism orbits](../properties/open-orbits.md) is
[regular](../properties/regular.md).

## Proof

Each point has a pseudometrizable neighbourhood, which is
[regular](pseudometrizable-implies-regular.md). The
[open refinements supplied by paracompactness](open-orbits-paracompact-refinement.md)
therefore give [regularity of the whole space](orbit-refinement-local-regularity.md).
$\blacksquare$
