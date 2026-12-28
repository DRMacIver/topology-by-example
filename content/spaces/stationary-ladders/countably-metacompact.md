---
value: false
status: lean
lean: TopologyByExample.StationaryLadders.not_countablyMetacompact
---
Take [pairwise disjoint stationary sets](../stationary-limits/results/labels.md)
$T_n\subseteq\omega_1$ for $n\in\mathbb N$. Give $p_s$ colour $n+1$
if $\sup s\in T_n$ and colour zero if $\sup s$ lies in none of
these sets. The sets $F_n$ of tips of colour greater than $n$ are
closed, since the tips form a closed discrete subspace. They decrease
to the empty set.

If the space were countably metacompact, there would be
[open supersets](../../theorems/countably-metacompact-decreasing-closed-sets.md)
$V_n\supseteq F_n$ with empty intersection. For some $k$ the set
$B$ of nodes outside $V_k$ must be uncountable, since countably many
countable sets cannot cover $\omega_1$.

The limit points of $B$ in the ordinal order form a closed unbounded
set. Indeed, they form a closed set and above any bound one may take
the supremum of a strictly increasing sequence from $B$. Choose such
a limit point $\delta\in T_k$ and an increasing sequence of nodes
from $B$ cofinal in $\delta$. Some $s\in\mathcal A$ meets its range
infinitely often. The common subsequence forces $\sup s=\delta$.
Thus $p_s\in F_k\subseteq V_k$, but every neighbourhood of $p_s$
meets $B$, a contradiction. $\blacksquare$
