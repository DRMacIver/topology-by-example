---
name: 'A partition into Lindelöf pieces'
kind: general
concerns:
  properties: [locally-lindelof, para-lindelof, lindelof]
status: lean
lean: TopologyByExample.LocallyLindelofSpace.clopen_partition
---
## Statement

Every [locally Lindelöf](../properties/locally-lindelof.md)
[para-Lindelöf](../properties/para-lindelof.md) space $X$ admits a
partition into clopen [Lindelöf](../properties/lindelof.md) subspaces.

## Proof

Choose a Lindelöf neighbourhood at each point. Take a locally countable
open refinement $\mathcal V$ of the cover by their interiors and discard
empty members. Any Lindelöf set meets only countably many members of
$\mathcal V$. Indeed, cover the set by open neighbourhoods each meeting
only countably many members and reduce to a countable subcover.

Join two members of $\mathcal V$ when they meet. Each member has
countably many neighbours, since it lies in a Lindelöf set.
The vertices reachable from any one vertex in $n$ steps form a
countable set by induction on $n$, so each component of the graph
is countable.

The unions over components are pairwise disjoint open sets covering
$X$, hence each is closed as well. Each lies in a countable union
of the original Lindelöf neighbourhoods and is closed there,
so is Lindelöf. $\blacksquare$
