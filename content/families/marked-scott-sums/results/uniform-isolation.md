---
name: A uniform isolating cylinder on a compact set
status: lean
lean: TopologyByExample.MarkedScottSum.uniform_isolation
order: 5
---
## Statement

For every compact $K\subseteq P_A$ and every $a\in A$ there is a $k$
such that $S\cap[a]_k\subseteq\{a\}$ for every $S\in K$.

## Proof

For each $k$, consider the supports avoiding $[a]_k\setminus\{a\}$.
This is an [open condition](avoidance.md). Indeed every support $S$
is [closed in $C$](closed-graph.md), and if $l$ isolates $a$ in $S$
then
$$
S\cap([a]_k\setminus\{a\})=(S\cap[a]_k)\setminus[a]_l
$$
is compact. The open sets increase with $k$ and cover $P_A$ by the
definition of allowed supports. One of them contains $K$.
$\blacksquare$
