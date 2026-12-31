---
name: 'Submetacompact locally pseudometrizable spaces are developable'
kind: implication
hypotheses: [submetacompact, locally-pseudometrizable]
conclusion: developable
status: lean
lean: TopologyByExample.HalfLineBridges.pseudo
---
## Statement

Every [submetacompact](../properties/submetacompact.md)
[locally pseudometrizable](../properties/locally-pseudometrizable.md)
space is [developable](../properties/developable.md).

## Proof

Each point has a pseudometrizable neighbourhood. Such a neighbourhood
[admits a development](pseudometrizable-implies-developable.md).
Submetacompactness lets us [combine these developments](submetacompact-local-developments.md).
$\blacksquare$
