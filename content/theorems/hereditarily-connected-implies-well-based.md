---
name: Hereditarily connected spaces are well based
kind: implication
hypotheses: [hereditarily-connected]
conclusion: well-based
status: lean
lean: TopologyByExample.HereditarilyConnectedSpace.wellBased
---
## Statement

Every [hereditarily connected](../properties/hereditarily-connected.md)
space is [well based](../properties/well-based.md).

## Proof

The open sets are linearly ordered by inclusion. Indeed, points in the
two differences of incomparable open sets would form a disconnected pair.

Fix a point $x$ and well order its open neighbourhoods. Keep a neighbourhood
if it contains no earlier neighbourhood. Every neighbourhood contains a retained
one, namely the first of its open subsets containing $x$. Of two retained
neighbourhoods the later must be contained in the earlier, by comparability. $\blacksquare$
