---
name: Cofinite refinement preserves uniqueness of sequential limits
kind: transfer
operator: cofinite-refinement
clauses:
  - [~arg1.unique-sequential-limits, result.unique-sequential-limits]
status: lean
lean: TopologyByExample.CofiniteRefinement.uniqueSequentialLimits
---
## Statement

If $X$ has [unique sequential limits](../properties/unique-sequential-limits.md), so does its [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$.

## Proof

Two limits of the same sequence in the refinement would also be limits
in the original topology, so they coincide. $\blacksquare$
