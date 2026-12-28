---
value: true
status: lean
lean: TopologyByExample.SingularRows.stronglyStarLindelof
---
Given an open cover, choose for each point $x$ a member $U_x$
containing it, with exceptional set $E_x$ and row bound $m_x$
as in the [definition](index.md).

Fix $n$. There are $|T_n|$ points whose label belongs to the
$n$th summand. For these points the union of the $E_x$ has
cardinality at most $|T_n|\cdot\mathfrak c=|T_n|<|T|$. Choose a
label $t_n$ outside this union.

The countable set $\mathbb N\times\{t_n:n\in\mathbb N\}$ meets
every $U_x$. Indeed, if the label of $x$ is in the $n$th summand,
then $(m_x,t_n)\in U_x$. Its star therefore covers the space.
$\blacksquare$
