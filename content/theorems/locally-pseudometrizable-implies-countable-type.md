---
name: 'Locally pseudometrizable spaces are of countable type'
kind: implication
hypotheses: [locally-pseudometrizable]
conclusion: countable-type
status: lean
lean: TopologyByExample.CountableTypeSpace.of_locallyPseudoMetrizable
---
## Statement

Every [locally pseudometrizable](../properties/locally-pseudometrizable.md)
space is [of countable type](../properties/countable-type.md).

## Proof

Each pseudometrizable neighbourhood is
[developable](pseudometrizable-implies-developable.md).
Hence each compact set
[has countable character](locally-developable-compact-character.md). $\blacksquare$
