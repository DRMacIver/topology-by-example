---
value: false
status: lean
lean: TopologyByExample.CountableScottLattice.not_frechetUrysohn
---
Write $g_m=G(r_0,r_0,(m))$ and let $C_m$ be the chain of points
$c_{g_m}(k)$ for $k\in\mathbb N$. Every open neighbourhood of
$p_{r_0}$ contains some $c_{r_0}(m)$, hence $p_{g_m}$ and thus a tail
of $C_m$. So $p_{r_0}$ lies in the closure of $\bigcup_m C_m$.

Selecting one point from each of any nonempty family of these chains
gives a Scott-closed set after taking the downward closure. Indeed, the
selected principal ideals meet pairwise only at the least cut, since a
point of the original poset below a chain node must lie in its row.
If a directed subset of their union contains a nonleast cut, the entire
subset lies in the unique ideal containing that cut. Its supremum is
there too.

A sequence in the union converging to $p_{r_0}$ could therefore visit
only finitely many chains. Otherwise select one visited point per chain
and take the open complement of their downward closure. This
neighbourhood of $p_{r_0}$ misses infinitely many terms. But finitely
many chains lie in the finite union of the closed ideals
$\downarrow p_{g_m}$ of their tips, which also misses $p_{r_0}$.
