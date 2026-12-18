---
name: Hereditary paracompactness and the measurable cardinal bound
kind: implication
hypotheses: [hereditarily-paracompact, t2, below-measurable]
conclusion: hereditarily-realcompact
status: lean
lean: TopologyByExample.hereditaryRealcompact_of_paracompact_below
---
## Statement

A [hereditarily paracompact](../properties/hereditarily-paracompact.md)
[Hausdorff](../properties/t2.md) space of cardinality
[below every measurable cardinal](../properties/below-measurable.md)
is [hereditarily realcompact](../properties/hereditarily-realcompact.md).

## Proof

Every subspace is paracompact and Hausdorff and satisfies the same
cardinal bound. Apply the
[realcompactness criterion for paracompact spaces](paracompact-hausdorff-below-measurable-implies-realcompact.md)
to each subspace. $\blacksquare$
