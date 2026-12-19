---
value: false
status: lean
lean: TopologyByExample.CountableScottLattice.no_alphaFour
---
Write $g_m=G(r_0,r_0,(m))$. Each countably infinite chain
$C_m=\{c_{g_m}(k):k\in\mathbb N\}$ converges to $c_{r_0}(0)$.
Indeed, every open neighbourhood of this point contains every
$p_{g_m}$, hence a tail of each chain.

If a convergent set at $c_{r_0}(0)$ met infinitely many of the
$C_m$, select a point of the intersection on each such chain.
Their downward closure is [Scott closed](frechet-urysohn.md) and
misses $c_{r_0}(0)$, since this point belongs to the base row.
Its complement is a neighbourhood missing infinitely many points
of the convergent set, a contradiction.
