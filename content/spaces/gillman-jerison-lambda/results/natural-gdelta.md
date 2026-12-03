---
name: The natural numbers form a $G_\delta$
status: lean
lean: TopologyByExample.GillmanJerisonLambda.isGδ_range_natural
references:
- source: gillman-jerison
  locator: 6P.5, p. 97
---
## Statement

The subset $\mathbb{N}$ is a $G_\delta$ subset of $\Lambda$.

## Proof

Since $\mathbb{N}$ is closed in the metrizable space $\mathbb{R}$, it is a countable intersection $\mathbb{N} = \bigcap_{k \in \mathbb{N}} U_k$ of subsets $U_k$ open in $\mathbb{R}$. Because $\mathbb{R}$ is locally compact and dense in the Hausdorff compactification $\beta\mathbb{R}$, $\mathbb{R}$ is open in $\beta\mathbb{R}$ and therefore open in $\Lambda$. Thus each $U_k$ is also open in $\Lambda$, so $\mathbb{N} = \bigcap_{k \in \mathbb{N}} U_k$ is a $G_\delta$ subset of $\Lambda$. $\blacksquare$
