---
name: Every sequence converges to every point
status: lean
lean: TopologyByExample.IndiscreteTopology.tendsto
order: 3
---
## Statement

Let $\mathcal{F}$ be a filter on a set $I$ and $f : I \to X$ a map. Then $f$
converges along $\mathcal{F}$ to every point of $X$. In particular every sequence
in $X$ converges to every point of $X$.

## Proof

The only neighbourhood of any point is $X$, and $f^{-1}(X) = I \in \mathcal{F}$.
$\blacksquare$
