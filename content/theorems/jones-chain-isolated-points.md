---
name: Isolated points and cellularity of a Jones chain
kind: general
status: lean
lean: TopologyByExample.DoubleJones.Data.not_countableChainCondition_and_half
concerns:
  properties: [countable-chain-condition]
---
## Statement

Let $H$ and $K$ be disjoint closed subsets of a space $Y$. Suppose that uncountably many points of $Y\setminus(H\cup K)$ are isolated in $Y$. Then neither the [Jones chain](../glossary/jones-chain.md) $J(Y,H,K)$ nor its upper half satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

Let $y\in Y\setminus(H\cup K)$ be isolated in $Y$. The set $\{y\}$ is open and misses $H\cup K$. So $\{[0,y]\}$ is open in the chain, and hence also in the upper half, which contains the level $0$. The map $y\mapsto[0,y]$ is injective. So the chain and its upper half have uncountably many isolated points, and the sets that consist of one of these points are disjoint, nonempty and open. $\blacksquare$
