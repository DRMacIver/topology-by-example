---
name: Uncountable locally countable hereditarily connected spaces have size $\aleph_1$
kind: implication
hypotheses: [hereditarily-connected, locally-countable, ~countable]
conclusion: cardinality-aleph-one
status: lean
lean: TopologyByExample.HereditarilyConnectedSpace.alephOne_of_locallyCountable
cross_ids:
  pi-base: [T000551]
---
## Statement

An uncountable [locally countable](../properties/locally-countable.md)
[hereditarily connected](../properties/hereditarily-connected.md) space has
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md).

## Proof

Choose a set $A$ of $\aleph_1$ points and for each of them choose a
countable open neighbourhood. These neighbourhoods cover the space.
Otherwise take a countable open neighbourhood of a missed point.
Since open sets are comparable by inclusion, it must contain all
the chosen neighbourhoods and hence $A$, a contradiction. A union
of $\aleph_1$ countable sets has cardinality at most $\aleph_1$. $\blacksquare$
