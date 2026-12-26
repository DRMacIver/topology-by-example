---
name: A countable closed compact cover gives metacompactness
kind: general
concerns:
  properties: [metacompact, sigma-compact]
status: lean
lean: TopologyByExample.CofiniteCross.metacompact_of_closed_cover
---
## Statement

Let $X$ be the union of countably many compact sets $K_n$, each closed in $X$.
Then $X$ is [metacompact](../properties/metacompact.md).

## Proof

Given an open cover, take a finite subfamily covering $K_n$ for each $n$.
From its members remove $K_0\cup\cdots\cup K_{n-1}$. The resulting sets
are open. Each point is covered at the first stage for which it belongs
to $K_n$, and at no later stage. Thus all these finite families together
give a point-finite open refinement. $\blacksquare$
