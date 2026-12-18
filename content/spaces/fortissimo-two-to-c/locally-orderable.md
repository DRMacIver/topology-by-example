---
value: false
status: lean
lean: TopologyByExample.SemilatticeSeedCompletions.fortissimoTwoToC_not_locallyOrderableSpace
---
Suppose the non-isolated point $p$ has a linearly orderable open neighbourhood $U$. In the fortissimo topology, $U$ has countable complement. For every $a < p$ in $U$, the ray $(a, \infty)_U$ is an open neighbourhood of $p$ in $U$, so its complement in $U$ is countable; hence $(-\infty, a]_U$ is countable. A linear order in which every principal initial segment is countable has cardinality at most $\aleph_1$, because otherwise transfinite recursion would produce a strictly increasing $\omega_1$-chain bounded above by some element $b$, contradicting countability of $(-\infty, b]$. Applying this to $(-\infty, p)_U$ and its order dual to $(p, \infty)_U$ gives $|U| \le \aleph_1 \le \mathfrak{c}$, and hence $|X| = |U| + |X \setminus U| \le \mathfrak{c}$, contradicting $|X| = 2^{\mathfrak{c}} > \mathfrak{c}$. $\blacksquare$
