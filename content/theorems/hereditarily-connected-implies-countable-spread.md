---
name: Hereditarily connected spaces have countable spread
kind: implication
hypotheses: [hereditarily-connected]
conclusion: countable-spread
status: lean
lean: TopologyByExample.countableSpread_of_hereditarilyConnected
---
## Statement

Every [hereditarily connected](../properties/hereditarily-connected.md) space has
[countable spread](../properties/countable-spread.md).

## Proof

A discrete subspace with two or more points is disconnected, since a
singleton and its complement separate it. Thus every discrete subspace
has at most one point. $\blacksquare$
