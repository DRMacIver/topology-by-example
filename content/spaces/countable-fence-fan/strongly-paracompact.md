---
value: false
status: lean
lean: TopologyByExample.Spaces.CountableFenceFan.not_stronglyParacompactSpace
---
Consider the family of open sets containing only finitely many edges of
height zero. It covers the space, since it includes $T_1$ and each arm
without the apex.

Suppose it has a star-finite open refinement $\mathcal V$. A member at
the apex contains $T_N$ for some $N$, hence all edges of height $N$.
If finitely many members of $\mathcal V$ cover the edges of height $n+1$,
only finitely many members of $\mathcal V$ meet any of these sets.
These latter members cover all the edges of height $n$. Indeed, every
member containing $e(m,n)$ meets any member containing $e(m,n+1)$ at the
shared vertex $v(m,n+1)$.

Descending from $N$ to zero, finitely many members cover all edges of
height zero. This is impossible, since there are infinitely many such
edges and each refining member contains only finitely many of them.
$\blacksquare$
