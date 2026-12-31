---
name: Discrete images detect Lindelöfness in strongly paracompact spaces
kind: general
concerns: {properties: [strongly-paracompact, discrete, lindelof]}
status: lean
lean: TopologyByExample.StronglyParacompactSpace.lindelof_iff_countable_range
---
## Statement

A [strongly paracompact](../properties/strongly-paracompact.md) space $X$
is [Lindelöf](../properties/lindelof.md) if and only if every locally
constant map on $X$ has countable range. A map is locally constant
precisely when it is continuous with the
[discrete](../properties/discrete.md) topology on its target.

## Proof

*If $X$ is Lindelöf.* The nonempty fibres of a locally constant map form
a disjoint open cover. Every subcover contains every fibre, so there are
only countably many.

*If all locally constant maps have countable range.* Given an open cover,
take a star-finite open refinement $\mathcal V$ and discard its empty
members. Join two members of $\mathcal V$ by an edge when they intersect.
From any member, only finitely many others can be reached in at most
$n$ steps, by induction on $n$. Thus every component of this graph is
countable.

Send each point to the graph component of any member containing it.
All members containing that point meet, so the map is well defined.
It is constant on each member of $\mathcal V$, hence locally constant.
Every graph component is attained, so there are only countably many.
It follows that $\mathcal V$ is countable. Choosing an original cover
member containing each member of $\mathcal V$ gives a countable
subcover. $\blacksquare$
