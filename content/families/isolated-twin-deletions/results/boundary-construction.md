---
name: 'Prescribed pair counts with omitted limits'
order: 21
status: lean
lean: TopologyByExample.IsolatedTwins.after_exists
---
## Statement

For every cardinal $\kappa\leq\mathfrak c$ there is a selective
$K$ with $|A|=\kappa$ such that the ambient system admits lower
selections and $\overline K\setminus K$ is uncountable. There
are $\mathfrak c$ isolated points in $K$ and a discrete set of
size $\mathfrak c$ in a separable subspace.

## Proof

Use the [original system](lower.md). Take $A$ of size
$\kappa$ inside the [reserve](../../paired-cantor-patches/results/reserve.md),
retaining all isolated lower points there. A lower selection
from subsets of $K$ converges in $K$ since every lower point is
retained. This gives selectivity. The [upper limits](boundary.md)
give the omitted points, and the [lower markers](markers.md)
give the discrete subspace. $\blacksquare$
