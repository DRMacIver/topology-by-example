---
name: 'Hereditarily connected spaces are countably pracompact'
kind: implication
hypotheses: [hereditarily-connected]
conclusion: countably-pracompact
status: lean
lean: TopologyByExample.HereditarilyConnectedSpace.countablyPracompact
---
## Statement

Every [hereditarily connected](../properties/hereditarily-connected.md) space is
[countably pracompact](../properties/countably-pracompact.md).

## Proof

In a nonempty space fix $x$. The intersection of its neighbourhoods
is [dense](hereditarily-connected-dense-saturations.md).
Every sequence in this intersection converges to $x$, so the intersection
witnesses countable pracompactness. In the empty space take the empty set. $\blacksquare$
