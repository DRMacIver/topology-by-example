---
name: Countable-dimensional hereditarily connected T₀ spaces are countable
kind: implication
hypotheses: [t0, countable-dimensional, hereditarily-connected]
conclusion: countable
status: lean
lean: TopologyByExample.countable_of_countableDimensional_hereditarilyConnected
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md)
[hereditarily connected](../properties/hereditarily-connected.md)
[T₀](../properties/t0.md) space is [countable](../properties/countable.md).

## Proof

Cover the space by countably many zero-dimensional subspaces. Each is
connected and T₀. Two distinct points in one of these subspaces would be
distinguished by a clopen set, contradicting connectedness. Thus each
subspace has at most one point. $\blacksquare$
