---
name: 'Reflection inside a graph space'
order: 20
status: lean
lean: TopologyByExample.MooreGraphs.Data.metricUpTo_iff
---
## Statement

For every infinite cardinal $\kappa$, each subspace of $X(A)$ of
size at most $\kappa$ is metrizable if and only if each closed
discrete set of size at most $\kappa$ has a disjoint expansion.

## Proof

*Sufficiency.* The [small-set criterion](small-expansions.md)
gives a cutoff separating all the labels of vertices retained
in the subspace. This suffices for the
[subspace criterion](subspaces.md), regardless of which edges
are retained.

*Necessity.* For $S\subseteq V$ of size at most $\kappa$ retain
the vertices of $S$ and all edges between them. There are at most
$\kappa$ points, since there are finitely many edges per ordered
pair and $\kappa$ is infinite. The [subspace criterion](subspaces.md)
gives a cutoff separating $S$. Apply the
[small-set criterion](small-expansions.md). $\blacksquare$
