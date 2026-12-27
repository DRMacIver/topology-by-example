---
name: 'Hereditarily connected spaces are compact-bounded'
kind: implication
hypotheses: [hereditarily-connected]
conclusion: compact-bounded
status: lean
lean: TopologyByExample.HereditarilyConnectedSpace.compactBounded
---
## Statement

Every [hereditarily connected](../properties/hereditarily-connected.md) space is
[compact-bounded](../properties/compact-bounded.md).

## Proof

The empty case is vacuous. For a point $x$ the intersection of its
neighbourhoods is [dense](hereditarily-connected-dense-saturations.md)
and compact, since any open set containing $x$ covers this intersection.
Use it for every sequence. $\blacksquare$
