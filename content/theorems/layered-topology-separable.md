---
name: Separable layered topologies
kind: general
concerns:
  properties: [separable]
status: lean
lean: TopologyByExample.DenseLayers.separableSpace
---
## Statement

Let $X$ be a space, let $P$ be a set with a reflexive and transitive relation $\le$, and let $\ell:X\to P$ be a function with [dense layers](../glossary/layered-topology.md). Suppose that $P$ is countable and that $X$ has a countable $\pi$-base, that is, a countable family of nonempty open sets such that every nonempty open set contains a member of the family. Then the layered topology is [separable](../properties/separable.md).

## Proof

For every member $B$ of the $\pi$-base and every $p\in P$ choose a point of $B$ with label $p$. These points form a countable set. Every nonempty open set of the layered topology contains $\{y\in U:\ell(y)\ge p\}$ for some nonempty open set $U\subseteq X$ and some label $p$. The set $U$ contains a member $B$ of the $\pi$-base, and the point that was chosen for $B$ and $p$ belongs to the given set. $\blacksquare$
