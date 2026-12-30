---
name: Stationarily many cuts with left cluster points
kind: general
concerns: {properties: [locally-countable, countable-extent]}
status: lean
lean: TopologyByExample.ChartOrdinal.stationary_cluster
---
## Statement

Let $X$ be a [locally countable](../properties/locally-countable.md)
[$T_1$](../properties/t1.md) space of [countable extent](../properties/countable-extent.md).
For any injection $a:\omega_1\to X$ the set of cuts $c<\omega_1$
admitting a left cluster point
$$
p\in\bigcap_{b<c}\overline{a[(b,c)]}
$$
is stationary, meaning that it meets every closed unbounded subset
of $\omega_1$.

## Proof

Fix a closed unbounded set $C$. By countable extent, $a[C]$ has
an accumulation point $p$. A countable neighbourhood of $p$
meets $a[C]$ only at bounded indices. Hence there is a least
$c$ for which $p$ is an accumulation point of $a[C\cap[0,c]]$.
Finite subsets of a $T_1$ space have no accumulation points, so $c>0$.

Given $b<c$, a neighbourhood of $p$ misses all points of
$a[C\cap[0,b]]$ other than possibly $p$. We can also avoid $a(c)$
if it differs from $p$. Thus every neighbourhood of $p$ meets
$a[C\cap(b,c)]$. This also shows $c$ is the supremum of
$C\cap[0,c)$, so $c\in C$. $\blacksquare$
