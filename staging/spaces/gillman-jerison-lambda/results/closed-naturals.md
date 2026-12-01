---
name: The closed discrete natural-number subspace
status: lean
lean: TopologyByExample.GillmanJerisonLambda.isClosedEmbedding_natural
references:
- source: gillman-jerison
  locator: 6P.4, p. 97
---
## Statement

The natural-number inclusion $\mathbb N\to\Lambda$, with $\mathbb N$ discrete, is a closed embedding.

## Proof

The inclusion factors through the usual real line, so it is an embedding. A point of Λ belongs to $H$ precisely when it is a natural-number point: every other point of $H$ was deleted. Thus $\mathbb N=H\cap\Lambda$ is closed. $\blacksquare$
