---
value: true
status: lean
lean: TopologyByExample.KatetovSubspace.exists_closed_discrete_continuum_le_hyperfilter
---
We show that $D$ is closed and discrete in $X$ and has cardinality $\mathfrak{c}$.

*$D$ is closed.* Its complement in $X$ is the set of principal ultrafilters, and
$\widehat{\{k\}} = \{\hat{k}\}$ is open, so that set is open.

*$D$ is discrete.* The open set $\widehat{E_r}$ meets $D$ only in $p_r$, since
[$E_r \in p_t$ only for $t = r$](results/almost-disjoint-points.md).

*$D$ has cardinality $\mathfrak{c}$.* For irrationals $r \ne t$ we have $p_r \ne p_t$, since
$E_r \in p_r$ and $E_r \notin p_t$. So $r \mapsto p_r$ is injective on the irrationals, which
have cardinality $\mathfrak{c}$, since $\mathbb{R}$ has cardinality $\mathfrak{c}$ and
$\mathbb{Q}$ is countable. $\blacksquare$
