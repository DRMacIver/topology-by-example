---
name: 'Patching local developments in submetacompact spaces'
kind: general
concerns:
  properties: [submetacompact, developable]
status: lean
lean: TopologyByExample.Develop.of_local_development
---
## Statement

Suppose $X$ is [submetacompact](../properties/submetacompact.md).
If each point has a [developable](../properties/developable.md)
neighbourhood, then $X$ is developable.

## Proof

Cover $X$ by interiors of developable neighbourhoods. Take a sequence
of open covers $\mathcal V_n$ refining this cover such that each
point belongs to only finitely many members at some stage. Each
$V\in\mathcal V_n$ is developable, since developments restrict to
subspaces.

In each $V$ choose a sequence of open covers witnessing developability,
replacing each cover by the common refinement by intersections of all
covers up to that stage. Thus at each point of $V$, all sufficiently
late stars lie in any prescribed neighbourhood in $V$. For each $n,m$,
combine the $m$th covers of all the members of $\mathcal V_n$. This
gives an open cover of $X$ since each $V$ is open.

Given a point $x$ and a neighbourhood $U$ of $x$, choose $n$ such that
$x$ lies in only finitely many $V\in\mathcal V_n$. For these finitely
many members choose one $m$ large enough that the star of $x$ in each
local $m$th cover lies in $U$. The star in the combined cover lies in
$U$ as well. This proves that the combined covers form a development. $\blacksquare$
