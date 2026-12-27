---
name: 'Countable neighbourhoods in completely regular pseudocompact spaces'
kind: implication
hypotheses: [completely-regular, pseudocompact, locally-countable]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.OpenClusters.local_countable
---
## Statement

A locally countable completely regular pseudocompact space is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Use regularity to choose an open neighbourhood of each point whose
closure lies in a countable neighbourhood. The closure is countable,
hence Lindelöf. It is regular, so it is
[paracompact](regular-lindelof-implies-paracompact.md) and therefore
[compact](pseudocompact-paracompact-closure.md). $\blacksquare$
