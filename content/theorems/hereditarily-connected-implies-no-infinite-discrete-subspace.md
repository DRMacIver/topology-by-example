---
name: "Discrete subspaces of hereditarily connected spaces"
kind: implication
hypotheses: [hereditarily-connected]
conclusion: no-infinite-discrete-subspace
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.of_hereditarilyConnected
---
## Statement

Every [hereditarily connected](../properties/hereditarily-connected.md) space has
[no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md).

## Proof

A discrete space with two or more points is disconnected. Thus a
discrete subspace has at most one point. $\blacksquare$
