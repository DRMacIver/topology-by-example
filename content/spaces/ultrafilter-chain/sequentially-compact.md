---
value: false
status: lean
lean: TopologyByExample.UltrafilterChain.not_seqCompactSpace
---
Take any subsequence of $0,1,2,\ldots$ and let $A$ be its range. It cannot
converge to an isolated point. To rule out convergence to $p_\alpha$,
identify $A$ with the set of finite binary strings. For each infinite
binary sequence take the set of its finite initial segments. This gives
$\mathfrak c$ infinite subsets of $A$ with pairwise finite intersections.

Each free ultrafilter contains at most one of these subsets. Since there
are fewer than $\mathfrak c$ indices $\beta\le\alpha$, some subset $B$
in this family belongs to none of the corresponding $F_\beta$. Its
complement in $\mathbb N$ belongs to all of them. Hence
$$
\{p_\beta:\beta\le\alpha\}\cup(\mathbb N\setminus B)
$$
is an open neighbourhood of $p_\alpha$ missing infinitely many terms
of the subsequence. $\blacksquare$
