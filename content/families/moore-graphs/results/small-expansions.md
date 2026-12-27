---
name: 'Cutoffs for small sets'
order: 19
status: lean
lean: TopologyByExample.MooreGraphs.Data.expandsUpTo_iff
---
## Statement

For a cardinal $\kappa$, all closed discrete sets of size at
most $\kappa$ have disjoint expansions if and only if a cutoff
separates each set of at most $\kappa$ labels.

## Proof

*Sufficiency.* The labels of the vertices in a closed discrete
set of size at most $\kappa$ are at most $\kappa$ in number.
Apply the [expansion criterion](expansions.md).

*Necessity.* Apply that criterion to the
[closed](vertices.md) [discrete](discrete-vertices.md)
set of vertices of any set of at most $\kappa$ labels. $\blacksquare$
