---
value: false
status: lean
lean: TopologyByExample.OrdinalHeightFilter.not_weightAtMostContinuum
---
Suppose there were a base of size at most $\mathfrak c$. Give
each basic neighbourhood $U$ of $p$ a distinct real label $r_U$
and choose $N(b_U,f_U)\subseteq U$. Define $g:\mathbb R\to\mathbb N$
by
$$
g(r_U)=f_U(r_U)+1,
$$
setting $g$ to zero off the labels. No such $U$ lies in $N(0,g)$.
Indeed, for $a>b_U$ the point $(a,(r_U,f_U(r_U)))$ belongs to
$U$ and misses $N(0,g)$. This contradicts the base property at
$p$. $\blacksquare$
