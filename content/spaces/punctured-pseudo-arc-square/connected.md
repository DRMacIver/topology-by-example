---
value: true
status: lean
lean: TopologyByExample.PseudoArcSquares.Punctured.preconnectedSpace
---
Fix $b\in P$ distinct from $a$. Each full horizontal or vertical copy
of $P$ in $X$ is [connected](../pseudo-arc/connected.md). For
$(x,y)\in X$ with $x\ne a$, the union of $\{x\}\times P$ and
$P\times\{b\}$ is a connected subset containing $(x,y)$ and $(b,b)$.
If $x=a$, then $y\ne a$, and $P\times\{y\}$ together with
$\{b\}\times P$ gives such a subset. These subsets cover $X$ and
share $(b,b)$, so $X$ is connected. $\blacksquare$
