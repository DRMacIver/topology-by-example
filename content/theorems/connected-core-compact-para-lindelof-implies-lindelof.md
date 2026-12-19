---
name: Connected core-compact para-Lindelöf spaces are Lindelöf
kind: implication
hypotheses: [connected, core-compact, para-lindelof]
conclusion: lindelof
status: lean
lean: TopologyByExample.lindelof_of_connected_coreCompact_paraLindelof
---
## Statement

Every [connected](../properties/connected.md) [core-compact](../properties/core-compact.md)
[para-Lindelöf](../properties/para-lindelof.md) space is [Lindelöf](../properties/lindelof.md).

## Proof

Given an open cover, refine it by open sets each way below a member of the
cover. Take a locally countable open refinement $\mathcal V$ of this second
cover and discard empty sets. Each $V\in\mathcal V$ is still way below some
original member $U$.

Cover $U$ by open neighbourhoods each meeting only countably many members
of $\mathcal V$. Finitely many of these neighbourhoods cover $V$, so $V$
meets only countably many members of $\mathcal V$.

Join intersecting members of $\mathcal V$ by edges. Each component of this
graph is countable, since from any vertex only countably many vertices can
be reached in each finite number of steps. The unions over the components
are disjoint open sets covering the space. By connectedness there is at most
one component. Thus $\mathcal V$ is countable, and choosing one original
member above each of its members gives a countable subcover. $\blacksquare$
