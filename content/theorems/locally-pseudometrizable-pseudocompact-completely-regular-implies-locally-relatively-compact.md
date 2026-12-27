---
name: 'Pseudometrizable neighbourhoods in completely regular pseudocompact spaces'
kind: implication
hypotheses: [completely-regular, pseudocompact, locally-pseudometrizable]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.OpenClusters.local_metric
---
## Statement

A locally pseudometrizable completely regular pseudocompact space is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Each point has an open neighbourhood whose closure lies in a
pseudometrizable subspace, by regularity. The closure is itself
pseudometrizable and therefore [paracompact](pseudometrizable-implies-paracompact.md).
Hence it is [compact](pseudocompact-paracompact-closure.md). $\blacksquare$
