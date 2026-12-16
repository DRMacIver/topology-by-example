---
name: Density at most continuum passes from the cofinite refinement to the original space
kind: transfer
operator: cofinite-refinement
clauses:
  - [~result.density-at-most-c, arg1.density-at-most-c]
status: lean
lean: TopologyByExample.SmallDensity.cofiniteRefinement
---
## Statement

If the [cofinite refinement](../operators/cofinite-refinement.md) of $X$ has
[density at most continuum](../properties/density-at-most-c.md), so does $X$.

## Proof

Every open subset of $X$ remains open in the refinement. A dense set
of size at most $\mathfrak c$ in the refinement therefore meets every
nonempty open subset of $X$. $\blacksquare$
