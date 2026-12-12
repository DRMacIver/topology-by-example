---
value: true
status: lean
lean: TopologyByExample.Spaces.SparseGapGrid.compactOpen
---
Write $d_n=(t_n,t_n)$ and $K=\{0\}\cup\{d_n:n\ge0\}$. Since
$d_n\to0$, the set $K$ is compact. From the upper cone of the origin
remove, for each $m\ge0$, the two outer edges
$$
S_m=\{(i,j):i,j\ge t_m,\ \max(i,j)=t_m+m+1\}
$$
and call the resulting set $U$. It contains $K$ since each removed
maximum lies strictly between successive diagonal coordinates.

To see that $U$ is open, every defining sequence based at $y\ge0$ is
eventually in the upper cone of the origin. Each horizontal or vertical
line meets only finitely many $S_m$, each in finitely many points.
On the diagonal sequence based at $y$, the maximum coordinate is
$t_n+\max(y_1,y_2)$. For large $n$ this lies between $t_n$ inclusive
and $t_n+n+1$ exclusive, so it misses every removed maximum.

By the [description of homeomorphisms](abelian-homeomorphism-group.md),
we need only test translations. If $K+g\subseteq U$, then $g\ge0$.
If $g\ne0$, put $n=\max(g_1,g_2)-1$. Then $d_n+g\in S_n$, a
contradiction. Thus the compact-open test $f[K]\subseteq U$ isolates
the identity. Replacing $U$ by any translate isolates the corresponding
translation, so the compact-open topology is discrete and both group
operations are continuous. $\blacksquare$
