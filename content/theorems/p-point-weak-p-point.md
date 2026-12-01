---
name: P-points are weak P-points
kind: general
status: lean
lean: TopologyByExample.SpecialPoints.IsPPoint.isWeakPPoint
concerns:
  properties: [t1]
  spaces: [stone-cech-remainder]
---
## Statement

In a $T_1$ space, every P-point is a weak P-point. A point $p$ is a *P-point*
if countable intersections of its neighbourhoods are neighbourhoods of $p$.
It is a *weak P-point* if $p\notin\overline A$ whenever $A$ is countable and
$p\notin A$.

## Proof

For a countable set $A$ avoiding $p$, each complement $X\setminus\{a\}$,
$a\in A$, is a neighbourhood of $p$. Their intersection is a neighbourhood
of $p$ disjoint from $A$, so $p\notin\overline A$. $\blacksquare$
