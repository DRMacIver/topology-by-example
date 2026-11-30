---
value: false
status: lean
lean: TopologyByExample.ModifiedFort.not_extremallyDisconnected
---
Split $\mathbb{R}$ into two disjoint infinite sets $A$ and $B$, for instance the negative and the
nonnegative reals. The set $A$ is open, as a set of reals. We show that its closure
$\overline{A}$ is not open.

The point $\infty_1$ lies in $\overline{A}$: an open set containing $\infty_1$ misses only finitely
many reals, and $A$ is infinite, so it meets $A$. No real $b \in B$ lies in $\overline{A}$, since
$\{b\}$ is an open set containing $b$ and missing $A$. So $\overline{A}$ contains $\infty_1$ but
misses the infinite set $B$ of reals. An open set containing $\infty_1$ misses only finitely many
reals, so $\overline{A}$ is not open. $\blacksquare$
