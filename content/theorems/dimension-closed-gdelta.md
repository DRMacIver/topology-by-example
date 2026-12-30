---
name: Covering dimension on the two sides of a closed Gδ
kind: general
concerns: {properties: [normal, finite-dimensional, dim-at-most-one]}
status: lean
lean: TopologyByExample.ChartDimension.dimension_union
---
## Statement

Let $L$ be a closed $G_\delta$ in a [normal](../properties/normal.md)
space $X$, and write $\dim$ for
[covering dimension](../properties/dim-at-most-one.md).
If $\dim L\le n$ and $\dim(X\setminus L)\le n$, then
$\dim X\le n$.

## Proof

Write $X\setminus L$ as a countable union of sets closed in $X$.
Each of these sets is also closed in $X\setminus L$, so it
[inherits the dimension bound](closed-subspace-covering-dimension.md).
Together with $L$ these sets form a countable closed cover of $X$.
Apply the [countable closed sum theorem](covering-dimension-countable-closed-sum.md). $\blacksquare$
