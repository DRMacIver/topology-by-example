---
name: 'The normality criterion'
order: 14
status: lean
lean: TopologyByExample.MooreGraphs.Data.normal_iff
---
## Statement

The space $X(A)$ is normal if and only if any two disjoint
subsets of $V$ have disjoint stars across them.

## Proof

*Sufficiency.* Apply the [two-set criterion](two-sets.md)
to arbitrary disjoint closed sets.

*Necessity.* The two sets of vertices are [closed](vertices.md),
so normality separates them. Apply the same criterion. $\blacksquare$
