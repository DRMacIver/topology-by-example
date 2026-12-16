---
value: true
status: lean
lean: TopologyByExample.MarkedBalogh.metaLindelof
---
Given an open cover, for each $(a,n)$ choose a member containing it
and intersect that member with the [open set](gdelta-diagonal.md)
$U_{a,n+1}$. The resulting sets still cover, since $m(a,a)=1$.

For $(b,k)$ to lie in the set indexed by $(a,n)$ we must have
$m(b,a)>0$ and $m(b,a)+k=n+1$. The marks at $b$ have
[countable support](results/transformation.md), so there are only
countably many choices of $a$, and each determines $n$. The refinement
is therefore point-countable. $\blacksquare$
