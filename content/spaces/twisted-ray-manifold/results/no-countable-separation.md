---
name: Countable families of open sets fail to distinguish points
status: lean
lean: TopologyByExample.ChartDiagonal.no_separation
order: 2
---
## Statement

For every countable family $\mathcal U$ of open sets there are
distinct points belonging to exactly the same members of $\mathcal U$.

## Proof

For each $V\in\mathcal U$, the [closure formula](closure.md)
applied to $X\setminus V$ shows that $V$ is a union of fibres of $P_i$
for all sufficiently late $i$. A countable set of countable ordinals
has a countable upper bound, so one $i$ works for the whole family.
For $j>i$, the distinct points $(a_j,0,0)$ and $(a_j,0,1)$ both map
to $(a_j,1,1,0)$ under $P_i$. $\blacksquare$
