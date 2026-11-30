---
name: Hereditarily connected spaces are hyperconnected
kind: implication
hypotheses: [hereditarily-connected]
conclusion: hyperconnected
status: lean
lean: TopologyByExample.HereditarilyConnectedSpace.preirreducibleSpace
cross_ids:
  pi-base: [T000546]
---
## Statement

Every [hereditarily connected](../properties/hereditarily-connected.md) space is
[hyperconnected](../properties/hyperconnected.md).

## Proof

Let $X$ be hereditarily connected and let $U$ and $V$ be nonempty open subsets of
$X$. The open sets of a hereditarily connected space form a chain, so one of $U$
and $V$ contains the other, and $U \cap V$ is the smaller of the two, which is
nonempty. $\blacksquare$
