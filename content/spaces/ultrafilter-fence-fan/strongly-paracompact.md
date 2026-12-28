---
value: false
status: lean
lean: TopologyByExample.UltrafilterFenceFan.not_stronglyParacompact
---
Every neighbourhood of $e(m,n)$ meets every neighbourhood of
$e(m,n+1)$, since each contains points of $V(m,n+1)$ indexed by a
member of $p$ and two members of $p$ always intersect.

Take the cover of all open sets containing only finitely many edges
of height zero. It covers because it includes $T_1$ and the individual
arms without the apex. Suppose it admits a star-finite open refinement
$\mathcal W$. For each edge choose $W_{m,n}\in\mathcal W$ containing it.

Some member of $\mathcal W$ contains $T_N$ for some $N$ and therefore
meets every $W_{m,N}$. By star-finiteness only finitely many distinct
sets occur among these choices. If only finitely many occur at height
$n+1$, the same holds at height $n$, since $W_{m,n}$ meets
$W_{m,n+1}$ for every $m$.

Descending to height zero gives finitely many members covering all
edges of height zero. This contradicts the choice of cover.
$\blacksquare$
