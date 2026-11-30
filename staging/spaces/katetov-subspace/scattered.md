---
value: true
status: lean
lean: TopologyByExample.KatetovSubspace.scatteredSpace_hyperfilter
---
Let $S \subseteq X$ be nonempty. We find a point of $S$ with a neighbourhood meeting $S$ only in
that point.

*If $S$ contains a principal ultrafilter $\hat{k}$*, its neighbourhood
$\widehat{\{k\}} = \{\hat{k}\}$ will do.

*Otherwise* $S \subseteq D$; pick $p_r \in S$. Its neighbourhood $\widehat{E_r} \cap X$ contains
no other point of $D$, since
[$E_r \in p_t$ only for $t = r$](results/almost-disjoint-points.md). $\blacksquare$
