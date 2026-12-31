---
name: 'Completely normal $T_1$ nodec spaces below every measurable cardinal are hereditarily realcompact'
kind: implication
hypotheses: [t1, completely-normal, below-measurable, nodec]
conclusion: hereditarily-realcompact
status: lean
lean: TopologyByExample.NodecSpace.hereditarilyRealcompact
lean_proof: "@TopologyByExample.NodecSpace.hereditarilyRealcompact X t h1 h2 h3 h4"
---
## Statement

Every [completely normal](../properties/completely-normal.md)
[$T_1$](../properties/t1.md) [nodec](../properties/nodec.md)
space of cardinality [below every measurable cardinal](../properties/below-measurable.md)
is [hereditarily realcompact](../properties/hereditarily-realcompact.md).

## Proof

Every subspace is normal, $T_1$ and inherits the cardinality bound.
It is nodec since a nowhere dense set in the subspace remains nowhere
dense in the whole space. Thus [every subspace is realcompact](normal-t1-nodec-below-measurable-realcompact.md).
$\blacksquare$
