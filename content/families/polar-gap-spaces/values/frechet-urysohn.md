---
property: frechet-urysohn
value: true
status: lean
lean: TopologyByExample.Alpha.PolarGap.frechet
lean_proof: TopologyByExample.Alpha.PolarGap.frechet G
---
Only limits at the two extra points need consideration. Each has a
neighbourhood excluding the other, so take $D\subseteq\mathbb N$.

If $p\in\overline D$, then $D\notin J$. Some $E\in I$ has infinite
intersection with $D$. The set $D\cap E$ belongs to $I$, so a bijective
enumeration [converges to $p$](../results/polars.md).

If $q\in\overline D$, then $D\notin I$. Some $D\cap A_\alpha$ is
infinite and belongs to $J$ since $A_\alpha\in J$. A bijective
enumeration [converges to $q$](../results/polars.md). $\blacksquare$
