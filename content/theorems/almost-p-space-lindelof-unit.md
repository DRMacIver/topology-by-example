---
name: A two-sided unit in a Hausdorff almost P-space is not a limit of a Lindelöf subspace missing it
kind: general
concerns: {properties: [almost-p-space, t2, lindelof, h-space]}
status: lean
lean: TopologyByExample.AlmostPSpace.unit_mem
---
## Statement

Let $X$ be a [Hausdorff](../properties/t2.md)
[almost P-space](../properties/almost-p-space.md). Suppose a continuous
map $m:X\times X\to X$ has a two-sided unit $e$. If $A$ is a
[Lindelöf](../properties/lindelof.md) subspace missing $e$, then
$e\notin\overline A$.

## Proof

For each $a\in A$, choose open neighbourhoods $U_a$ of $a$ and $V_a$
of $e$ with $m(U_a\times V_a)\cap V_a=\varnothing$. Indeed $m(a,e)=a$
and we can separate $a$ from $e$ by disjoint open sets before applying
continuity.

Choose countably many $U_a$ covering $A$. The intersection of the
corresponding $V_a$ is a $G_\delta$ containing $e$, so it contains a
nonempty open set $W$. Fix $y\in W$. For every $x\in A$ we have
$m(x,y)\notin W$ by the choice of the covering sets. But $m(e,y)=y$
belongs to $W$, so the inverse image of $W$ under $x\mapsto m(x,y)$
separates $e$ from $A$. $\blacksquare$
