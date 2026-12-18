---
name: Connected locally countable meta-Lindelöf spaces are countable
kind: implication
hypotheses: [meta-lindelof, connected, locally-countable]
conclusion: countable
status: lean
lean: TopologyByExample.countable_of_connected_locallyCountable_metaLindelof
---
## Statement

Every [connected](../properties/connected.md)
[locally countable](../properties/locally-countable.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space is
[countable](../properties/countable.md).

## Proof

Cover the space by countable open neighbourhoods and choose a
point-countable open refinement. Discard the empty set. Form a graph
whose vertices are the members of the refinement, joining any two that
meet. Each vertex has at most countably many neighbours, since it has
only countably many points and each belongs to only countably many members.
Starting at one vertex, only countably many vertices are reachable in
any given number of steps, so each graph component is countable.

The unions of the members in the respective components are disjoint
open sets covering the space. By connectedness there is at most one
component. Thus the space is a countable union of countable sets. $\blacksquare$
