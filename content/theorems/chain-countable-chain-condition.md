---
name: The countable chain condition for chains along thick families
kind: general
concerns:
  properties: [countable-chain-condition]
status: lean
lean: TopologyByExample.JonesChain.countableChainCondition
---
## Statement

If $Z$ satisfies the [countable chain condition](../properties/countable-chain-condition.md), then so does every [chain](../glossary/chain-along-thick-family.md) $C_A(Z)$.

## Proof

Let $\mathcal U$ be a family of pairwise disjoint nonempty open subsets of $C_A(Z)$. Every neighbourhood of an apex contains points of copies. So every $U\in\mathcal U$ meets some copy $Z_n$. For a fixed $n$ the sets $\kappa_n^{-1}(U)$ with $U\in\mathcal U$ are open in $Z$ and pairwise disjoint. So only countably many of them are nonempty. Hence $\mathcal U$ is a countable union of countable families. $\blacksquare$
