---
name: 'Completely normal $T_1$ $\Delta$-spaces below every measurable cardinal are hereditarily realcompact'
kind: implication
hypotheses: [t1, completely-normal, below-measurable, delta-set-space]
conclusion: hereditarily-realcompact
status: lean
lean: TopologyByExample.DeltaSetSpace.hereditarilyRealcompact
lean_proof: "@TopologyByExample.DeltaSetSpace.hereditarilyRealcompact X t h1 h2 h3 h4"
---
## Statement

Every [completely normal](../properties/completely-normal.md)
[$T_1$](../properties/t1.md)
[$\Delta$-space](../properties/delta-set-space.md) of cardinality
[below every measurable cardinal](../properties/below-measurable.md)
is [hereditarily realcompact](../properties/hereditarily-realcompact.md).

## Proof

Each subspace is normal and $T_1$ and satisfies the same cardinal
bound. A decreasing sequence of subsets of the subspace with
empty intersection is such a sequence in the original space.
Intersect the resulting open expansions with the subspace to see
that it too has the $\Delta$ property. Thus
[it is realcompact](normal-t1-delta-set-space-below-measurable-realcompact.md).
$\blacksquare$
