---
name: Hereditarily connected spaces are coherent
kind: implication
hypotheses: [hereditarily-connected]
conclusion: coherent
status: lean
lean: TopologyByExample.HereditarilyConnectedSpace.coherent
---
## Statement

Every [hereditarily connected](../properties/hereditarily-connected.md) space is
[coherent](../properties/coherent.md).

## Proof

The open sets form a chain under inclusion. So do the saturated sets, which
are intersections of open sets. Indeed, if $x\in K\setminus L$ and
$y\in L\setminus K$ for saturated sets $K,L$, some open set contains $K$
but misses $y$ and another contains $L$ but misses $x$. These open sets
would be incomparable. Thus the intersection of two compact saturated sets
is the smaller of the two, and is compact. $\blacksquare$
