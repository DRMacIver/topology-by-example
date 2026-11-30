---
value: false
status: lean
lean: TopologyByExample.ModifiedFort.not_extremallyDisconnected
---
Split $N$ into two disjoint infinite sets $A$ and $B$ (for $N = \mathbb{R}$, the negative and the
nonnegative reals). The set $A$ is open, as a subset of $N$. We show that its closure
$\overline{A}$ is not open.

The point $\infty_1$ lies in $\overline{A}$: an open set containing $\infty_1$ misses only finitely
many points of $N$, and $A$ is infinite, so it meets $A$. No point $b \in B$ lies in $\overline{A}$, since
$\{b\}$ is an open set containing $b$ and missing $A$. So $\overline{A}$ contains $\infty_1$ but
misses the infinite set $B \subseteq N$. An open set containing $\infty_1$ misses only finitely many
points of $N$, so $\overline{A}$ is not open. $\blacksquare$
