---
name: Graphs with uncountably many metric edges and the countable chain condition
kind: general
concerns:
  properties: [countable-chain-condition]
status: lean
lean: TopologyByExample.MetricGraph.not_countableChainCondition
---
## Statement

Let $X$ be a space, let $E$ be a set of edges on $X$, and let $K$ be a metric space with two different marked points $p$ and $q$. Suppose that $K$ has a point different from $p$ and $q$, and that $E$ is uncountable. Then the [graph $G=G_E(X;K)$](../glossary/metric-edge-graph.md) does not satisfy the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

For $i\in E$ let $O_i$ be the set of inner points of $i$. The sets $O_i$ are nonempty, open and pairwise disjoint, and there are uncountably many of them. $\blacksquare$
