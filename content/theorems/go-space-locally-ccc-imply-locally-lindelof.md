---
name: 'Lindelöf neighbourhoods in locally ccc generalized ordered spaces'
kind: implication
hypotheses: [go-space, locally-ccc]
conclusion: locally-lindelof
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.locallyLindelof_of_locallyCCC
---
## Statement

Every [locally ccc](../properties/locally-ccc.md)
[generalized ordered space](../properties/go-space.md) is
[locally Lindelöf](../properties/locally-lindelof.md).

## Proof

Each point has an open neighbourhood $V$ satisfying the countable
chain condition, obtained by taking the interior of a neighbourhood
with that property. The order restricted to $V$ still gives convex
neighbourhood bases. Thus $V$ is
[hereditarily Lindelöf](go-space-countable-chain-condition-implies-hereditarily-lindelof.md)
and in particular Lindelöf. $\blacksquare$
