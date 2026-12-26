---
name: The neighbourhood filter embedding
kind: general
status: lean
lean: TopologyByExample.Nyikos.Point.isEmbedding_base
concerns:
  properties: [first-countable, t0]
---
## Statement

For a [first countable](../properties/first-countable.md)
[Kolmogorov space](../properties/t0.md) $X$, the map
$x\mapsto\mathcal N_x$ taking each point to its neighbourhood
filter embeds $X$ in the [space of filters $P(X)$](nyikos-filters.md).

## Proof

First countability ensures that each $\mathcal N_x$ belongs to
$P(X)$. The Kolmogorov property distinguishes any two points by
an open set, hence by their neighbourhood filters. The inverse image
of $O(U)$ is $\operatorname{int}U$, and every open subset of $X$
arises this way. $\blacksquare$
