---
name: 'A closed product obstructing normality'
order: 9
status: lean
lean: TopologyByExample.MichaelScale.closed_baire
---
## Statement

Let $X$ be Hausdorff and fail countable compactness. Every infinite
power of $X$ contains a closed copy of $\mathbb N^{\mathbb N}\times X$.

## Proof

Take a countably infinite closed discrete subset of $X$. Use it in
countably many coordinates, leave one further coordinate free, and
fix all remaining coordinates. The resulting subspace is closed.

For $X=M_s$ use the [closed discrete sequence](naturals.md).
The product fails [Lindelöfness](baire-product.md) and
[normality](normal.md), since the scale is unbounded and the
[core](core.md) fails the [metric criterion](metric.md). $\blacksquare$
