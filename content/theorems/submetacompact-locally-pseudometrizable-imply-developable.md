---
name: 'Locally pseudometrizable submetacompact spaces are developable'
kind: implication
hypotheses: [submetacompact, locally-pseudometrizable]
conclusion: developable
status: lean
lean: TopologyByExample.Develop.of_local_pseudometric
---
## Statement

Every [submetacompact](../properties/submetacompact.md)
[locally pseudometrizable](../properties/locally-pseudometrizable.md)
space is [developable](../properties/developable.md).

## Proof

Each point has a pseudometrizable neighbourhood, which is
[developable](pseudometrizable-implies-developable.md).
Apply the [local development theorem](submetacompact-local-development.md). $\blacksquare$
