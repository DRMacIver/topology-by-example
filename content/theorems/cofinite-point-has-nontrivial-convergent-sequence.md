---
name: Convergence to the cofinite point
kind: transfer
operator: cofinite-point
clauses:
  - [arg1.finite, result.has-nontrivial-convergent-sequence]
lean_proof: >-
  or_iff_not_imp_left.mpr (fun hn ↦ by
  have : Infinite X := ⟨hn⟩; exact TopologyByExample.CofinitePoint.hasSequence)
status: lean
lean: TopologyByExample.CofinitePoint.hasSequence
---
## Statement

If $X$ is infinite, the [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ has a [convergent injective sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

Choose any injective sequence in $X$. Each neighbourhood of the new point omits finitely many points and hence misses only finitely many terms. $\blacksquare$
