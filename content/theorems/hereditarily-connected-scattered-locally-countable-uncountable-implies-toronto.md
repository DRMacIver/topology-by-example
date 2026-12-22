---
name: Uncountable locally countable hereditarily connected scattered spaces are Toronto
kind: implication
hypotheses: [hereditarily-connected, scattered, locally-countable, ~countable]
conclusion: toronto
status: lean
lean: TopologyByExample.HereditarilyConnectedSpace.toronto_of_locallyCountable
---
## Statement

Every uncountable [locally countable](../properties/locally-countable.md),
[hereditarily connected](../properties/hereditarily-connected.md)
[scattered](../properties/scattered.md) space is [Toronto](../properties/toronto.md).

## Proof

The open sets are the
[lower sets of a well-order](hereditarily-connected-scattered-well-order.md).
Every proper initial segment is contained in each neighbourhood of its first
omitted point. This point has a countable neighbourhood, so the segment is
countable and hence smaller than the whole space. The
[Toronto criterion](toronto-lower-sets-well-order.md) applies. $\blacksquare$
