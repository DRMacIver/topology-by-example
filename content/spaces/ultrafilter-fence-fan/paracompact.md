---
value: true
status: lean
lean: TopologyByExample.UltrafilterFenceFan.paracompact
---
Let $\mathcal U$ be an open cover. Choose a tail $T_N$ contained in
a member covering $a$. For each $e(m,n)$ with $n<N$, intersect a
member of $\mathcal U$ covering this edge with the open set
$$
\{e(m,n)\}\cup V(m,n)\cup V(m,n+1).
$$

These intersections together with $T_N$ form a locally finite family.
Indeed $T_{N+1}$ misses all the intersections, and each open arm meets
at most $N$ of them. The family covers the apex and every edge.

Add the singletons of all uncovered points. They are open, and at
each previously covered point a member of the original family is a
neighbourhood missing all the new singletons. At each new point its
own singleton suffices. This gives a locally finite open refinement.
$\blacksquare$
