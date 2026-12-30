---
name: Zero-dimensional submaximal spaces of countable extent are hereditarily paracompact
kind: implication
hypotheses: [zero-dimensional, submaximal, countable-extent]
conclusion: hereditarily-paracompact
status: lean
lean: TopologyByExample.SubmaximalSpace.hereditary_of_countable_extent
---
## Statement

Every [zero-dimensional](../properties/zero-dimensional.md)
[submaximal](../properties/submaximal.md) space of
[countable extent](../properties/countable-extent.md) is
[hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

There are [only countably many non-isolated points](countable-extent-submaximal-nonisolated.md).
Thus [every subspace is ultraparacompact](countable-derivative-ultraparacompact-subspaces.md).
A disjoint open cover is locally finite, witnessed at each point
by the unique member containing it. $\blacksquare$
