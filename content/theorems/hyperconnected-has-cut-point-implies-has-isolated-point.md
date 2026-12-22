---
name: 'Cut points of hyperconnected spaces are isolated'
kind: implication
hypotheses: [hyperconnected, has-cut-point]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.HasCutPoint.isolated_of_hyperconnected
cross_ids:
  pi-base: [T000619]
---
## Statement

A [hyperconnected](../properties/hyperconnected.md) space with a [cut point](../properties/has-cut-point.md) has an isolated point.

## Proof

Let $p$ be a cut point. Express the two pieces of a separation of the punctured space as the traces of open sets $U$ and $V$ of the whole space. Hyperconnectedness ensures that $U$ and $V$ meet. Their only possible common point is $p$, so $\{p\}=U\cap V$ is open. $\blacksquare$
