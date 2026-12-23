---
name: The countable chain condition for layered topologies
kind: general
concerns:
  properties: [countable-chain-condition]
status: lean
lean: TopologyByExample.DenseLayers.ccc
---
## Statement

Let $X$ be a space, let $P$ be a set with a reflexive and transitive relation $\le$, and let $\ell:X\to P$ be a function with [dense layers](../glossary/layered-topology.md). Suppose that $P$ is countable and that $X$ satisfies the [countable chain condition](../properties/countable-chain-condition.md). Then the layered topology satisfies the countable chain condition.

## Proof

Let $\mathcal S$ be a family of disjoint nonempty open sets in the layered topology. For every $S\in\mathcal S$ there are a nonempty open set $U_S\subseteq X$ and a label $p_S$ such that $S$ contains all points of $U_S$ with labels $\ge p_S$. Let $S,T\in\mathcal S$ be different with $p_S=p_T$. If $U_S\cap U_T$ were not empty, then it would contain a point with label $p_S$, and this point would belong to $S\cap T$. So $U_S\cap U_T=\varnothing$. Since $X$ satisfies the countable chain condition, there are only countably many $S\in\mathcal S$ with a given label $p_S$. As $P$ is countable, $\mathcal S$ is countable. $\blacksquare$
