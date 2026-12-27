---
name: 'Hereditarily connected spaces are selectively sequentially pseudocompact'
kind: implication
hypotheses: [hereditarily-connected]
conclusion: selectively-sequentially-pseudocompact
status: lean
lean: TopologyByExample.HereditarilyConnectedSpace.selectivelySequentially
---
## Statement

Every [hereditarily connected](../properties/hereditarily-connected.md) space is
[selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md).

## Proof

Given a sequence of nonempty open sets, fix a point $x$.
The intersection of its neighbourhoods is
[dense](hereditarily-connected-dense-saturations.md). Choose points
there from the given sets. They form a sequence converging to $x$. $\blacksquare$
