---
name: 'Subsets of the square'
order: 24
status: lean
lean: TopologyByExample.FiniteTests.Data.square_subset_gdelta
---
## Statement

Every subset of the square is $G_\delta$.

## Proof

Use the [countable closed discrete cover](../values/sigma-closed-discrete.md).
Products of any two members are closed and discrete in the square.
Intersect the complement of the given subset with each such product.
The intersections are closed and their countable union is the
whole complement. $\blacksquare$
