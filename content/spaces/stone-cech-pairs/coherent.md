---
value: true
status: lean
lean: TopologyByExample.StoneCechPairs.coherent
---
Let $K$ be compact and [saturated](../../properties/coherent.md).
Every open set containing $K$ contains $p_n$ whenever $b_n\in K$,
so saturation gives $r(K)=K\cap Q$. This trace is compact by
[continuity of $r$](results/projection.md). Also $K$ contains only
finitely many $b_n$, since finitely many members of the cover by
$Q$ and all the $D_n$ suffice to cover $K$.

For two such sets, the intersection of their traces is compact
because $Q$ is [Hausdorff](../stone-cech-naturals/t2.md).
Their intersection in $X$ adds at most finitely many lower points to
this compact set, so is compact. $\blacksquare$
