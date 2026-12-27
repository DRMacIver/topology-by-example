---
name: 'A σ-discrete base for a pseudometric topology'
kind: implication
hypotheses: [pseudometrizable]
conclusion: sigma-discrete-base
status: lean
lean: TopologyByExample.SigmaDiscreteBase.of_pseudometrizable
---
## Statement

Every [pseudometrizable space](../properties/pseudometrizable.md)
has a [σ-discrete base](../properties/sigma-discrete-base.md).

## Proof

The space is [paracompact](pseudometrizable-implies-paracompact.md)
and [normal](pseudometrizable-implies-perfectly-normal.md).
It is therefore [fully $T_4$](normal-paracompact-implies-fully-t4.md)
and hence [collectionwise normal](fully-t4-implies-collectionwise-normal.md).
The covers by balls of radius $1/(n+1)$ form a
[development](pseudometrizable-implies-developable.md).
Apply the [σ-discrete base theorem](collectionwise-normal-developable-imply-sigma-discrete-base.md). $\blacksquare$
