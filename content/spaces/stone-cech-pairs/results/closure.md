---
name: Closure of an open set
order: 2
status: lean
lean: TopologyByExample.StoneCechPairs.closure_open
---
## Statement

For every open set $U$ in $X$,
$$
\overline U=r^{-1}\bigl(\overline{U\cap Q}^{\,Q}\bigr),
$$
where the closure on the right is taken in $Q$.

## Proof

Every open set $V$ satisfies $r(V)=V\cap Q$, since $b_n\in V$ implies
$p_n\in V$. By [continuity of the projection](projection.md), the right
side is a closed set containing $U$.

Conversely, if $r(x)\in\overline{U\cap Q}^{\,Q}$ and $V$ is an open
neighbourhood of $x$, then $V\cap Q$ is an open neighbourhood of $r(x)$
in $Q$. Hence $V\cap Q$ meets $U\cap Q$, so $x\in\overline U$.
$\blacksquare$
