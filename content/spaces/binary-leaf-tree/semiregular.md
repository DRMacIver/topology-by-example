---
value: false
status: lean
lean: TopologyByExample.BinaryLeafTree.not_semiregularSpace
---
Let $x$ be the leaf whose bits are all zero. For each $n$, let $e_n$
be the leaf with just its $n$th bit equal to one.
The set $E=\{e_n:n\in\mathbb N\}$ is
[closed](countable-tightness.md).

Suppose there is a [regular open](../../properties/semiregular.md)
neighbourhood $U$ of $x$ disjoint from $E$. Choose a box
$B(x,a,b,F)\subseteq U$. The open box $B(x,a,b,\emptyset)$ is contained
in $\overline{U}$, since its intersection with the
[dense set of points of rational height below one](separable.md)
lies in $U$. Hence it lies in $\operatorname{int}\overline{U}=U$.
But every $e_n$ with $r_n>a$ belongs to this larger box, a contradiction.
$\blacksquare$
