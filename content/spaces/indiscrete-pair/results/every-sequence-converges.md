---
name: Every sequence converges to both points
status: lean
lean: TopologyByExample.IndiscretePair.tendsto
order: 3
---
## Statement

Let $\mathcal{F}$ be a filter on a set $I$ and $f : I \to \{0, 1\}$ a map. Then
$f$ converges along $\mathcal{F}$ to each of the two points. In particular every
sequence converges to $0$ and to $1$.

## Proof

The only neighbourhood of either point is $\{0, 1\}$, and
$f^{-1}(\{0, 1\}) = I \in \mathcal{F}$. $\blacksquare$
