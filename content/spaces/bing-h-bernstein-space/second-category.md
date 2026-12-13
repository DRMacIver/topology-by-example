---
value: false
status: lean
lean: TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHBernsteinSpace.not_secondCategory
---
The [Bernstein connected set](../bernstein-connected-set/index.md) $B$ is [not of second category](../bernstein-connected-set/second-category.md), so $B = \bigcup_{n \in \mathbb{N}} S_n$ for a countable family of nowhere dense subsets $S_n \subseteq B$. The closed vertex set $V \subseteq X$ is nowhere dense because every open neighbourhood of a vertex meets its incident open edges. For each $n$, let $T_n \subseteq X$ be the union of the copies of $S_n \cap B^{\circ}$ across all open edges. Every nonempty open set in $X$ meets some open edge $e$ in a nonempty open subset of $B^{\circ}$, which contains a nonempty open set disjoint from $\overline{S_n}$ in $B$ and hence disjoint from $\overline{T_n}$ in $X$. Thus each $T_n$ is nowhere dense, and $X = V \cup \bigcup_{n \in \mathbb{N}} T_n$ is meagre. $\blacksquare$
