---
name: 'Ordered neighbourhoods and pseudocompactness under the countable chain condition'
kind: implication
hypotheses: [completely-regular, pseudocompact, locally-orderable, countable-chain-condition]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.OpenClusters.local_order
---
## Statement

A locally orderable completely regular pseudocompact space satisfying
the countable chain condition is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Fix a point and a linearly orderable neighbourhood. The interior
of the neighbourhood is a [generalized ordered space](../properties/go-space.md)
and inherits the countable chain condition by openness. Hence it is
[hereditarily Lindelöf](go-space-countable-chain-condition-implies-hereditarily-lindelof.md).

Choose an open neighbourhood of the point with closure inside this
interior. The closure is regular and Lindelöf, so it is
[paracompact](regular-lindelof-implies-paracompact.md) and therefore
[compact](pseudocompact-paracompact-closure.md). $\blacksquare$
