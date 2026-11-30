---
property: extremally-disconnected
value: false
when: [uncountable]
status: lean
lean: TopologyByExample.Fortissimo.not_extremallyDisconnected
---
Since $X$ is infinite, it has the same cardinality as the disjoint union of two copies of itself,
so $X$ is the union of two disjoint sets $A$ and $B$, each in bijection with $X$ and hence
uncountable. The set $A$ is open, as a subset of $X$. We show that its closure $\overline{A}$ is
not open.

The point $p$ lies in $\overline{A}$: an open set $U$ containing $p$ has countable complement, and
$A$ is uncountable, so $U$ meets $A$. No point $b \in B$ lies in $\overline{A}$, since $\{b\}$ is
an open set containing $b$ and missing $A$. So $\overline{A}$ contains $p$, and its complement
contains the uncountable set $B$. An open set containing $p$ has countable complement, so
$\overline{A}$ is not open. $\blacksquare$
