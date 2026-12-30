---
name: 'Density and the category invariants of the refinement'
order: 7
status: lean
lean: TopologyByExample.MeasureInterval.example_category_numbers
---
## Statement

Let $\mathcal N$ be the Lebesgue null ideal on the real line and
$\mathcal M(X)$ the ideal of meagre subsets of $X$. Write
$\operatorname{non}$ for the least size of a set outside an ideal
and $\operatorname{cov}$ for the least size of a cover by members
of the ideal. Then
$$
d(X)=\operatorname{non}(\mathcal M(X))=\operatorname{non}(\mathcal N),
\qquad
\operatorname{cov}(\mathcal M(X))=\operatorname{cov}(\mathcal N).
$$

## Proof

For the [density and uniformity calculation](../../../theorems/measure-traces-density-number.md),
a dense subset has outer measure one. In the other direction, a
positive outer measure set on the line gives a dense subset of
the interval by taking all its rational translates and restricting.

The [covering calculation](../../../theorems/measure-traces-covering-number.md)
is especially direct here. Restrict a null cover of the line to the
interval. Conversely, for each set $M$ of a meagre cover of $X$,
the set $M+\mathbb Q$ is null since $M$ is [null](meagre-sets.md).
These enlarged sets cover the line since $(0,1)+\mathbb Q=\mathbb R$. $\blacksquare$
