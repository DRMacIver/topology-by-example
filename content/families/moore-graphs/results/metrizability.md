---
name: 'The global cutoff test'
order: 16
status: lean
lean: TopologyByExample.MooreGraphs.Data.metrizable_iff
---
## Statement

The space $X(A)$ is metrizable if and only if a cutoff separates
all of $V$.

## Proof

*Sufficiency.* Apply the [subspace criterion](subspaces.md)
to $Y=X(A)$ with the given cutoff.

*Necessity.* Every edge and both its endpoints are present in
$X(A)$, so the same criterion gives cutoffs on the whole graph. $\blacksquare$
