---
name: Cellularity of a Jones chain
kind: general
status: lean
lean: TopologyByExample.DoubleJones.Data.countableChainCondition_of_space
concerns:
  properties: [countable-chain-condition]
---
## Statement

Let $H$ and $K$ be disjoint closed subsets of a space $Y$ such that $Y\setminus(H\cup K)$ is dense in $Y$. If the [Jones chain](../glossary/jones-chain.md) $J(Y,H,K)$ satisfies the [countable chain condition](../properties/countable-chain-condition.md), then so does $Y$.

## Proof

Let $\mathcal S$ be a family of pairwise disjoint nonempty open subsets of $Y$. For $S\in\mathcal S$ let $S'=S\setminus(H\cup K)$. This set is open, and it is nonempty because $Y\setminus(H\cup K)$ is dense. The set $[0,S']$ is open in $J(Y,H,K)$, since $S'$ misses $H\cup K$. The map $y\mapsto[0,y]$ is injective, so the sets $[0,S']$ with $S\in\mathcal S$ are nonempty and pairwise disjoint. If the chain satisfies the countable chain condition, then there are only countably many of them, and $\mathcal S$ is countable. $\blacksquare$
