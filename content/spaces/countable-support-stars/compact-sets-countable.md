---
value: true
status: lean
lean: TopologyByExample.CountableSupportStars.compactSetsCountable
---
By [submaximality](submaximal.md), any compact set $K$ contains
[only finitely many nonisolated points](../../theorems/submaximal-compact-nonisolated.md).
In particular the set
$$
C=\{0\}\cup\bigcup_{p_S\in K} S
$$
is countable. Suppose $K$ contains infinitely many $d_t$ with
$t\notin C$, and let $J$ be a countably infinite set of such indices.
Then $\{d_t:t\in J\}$ is closed in $K$. Indeed, the set consisting
of $q$, all $d_t$ with $t\notin J$ and all $p_S$ in $K$ is open,
and its trace on $K$ is the complement of the chosen points. This
would give an infinite closed discrete subspace of a compact space.
Thus $K$ has only finitely many isolated points with indices outside
$C$ and is countable. $\blacksquare$
