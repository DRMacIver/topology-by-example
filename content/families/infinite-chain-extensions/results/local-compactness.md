---
name: Local compactness
order: 11
when: [closed]
status: lean
lean: TopologyByExample.InfiniteChain.locallyCompact_iff
---
## Statement

Suppose compact residuals are closed. Then $E$ is locally compact
if and only if $Z$ is locally compact.

## Proof

*From $Z$ to $E$.* If $Z$ is locally compact, inside any
[basic neighbourhood](neighbourhoods.md) $W_y\cap\pi^{-1}V$ of $y$
choose $W_y\cap\pi^{-1}K$ with $K\subseteq V$ a compact neighbourhood
of $\pi(y)$. This neighbourhood projects onto $K$ since $W_y$ meets
every fibre, so it is [compact](compact-subsets.md).

*From $E$ to $Z$.* Given a neighbourhood $V$ of $z\in Z$, choose a compact
neighbourhood of $z$ in $E$ inside $\pi^{-1}V$. Its projection is
compact and is a neighbourhood by [openness](open-projection.md). $\blacksquare$
