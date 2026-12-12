---
name: Hyperconnectedness of a cofinite-point extension
kind: transfer
operator: cofinite-point
clauses:
  - [~result.hyperconnected, arg1.hyperconnected]
  - [~arg1.hyperconnected, arg1.finite, result.hyperconnected]
lean_proof: >-
  ⟨TopologyByExample.CofinitePoint.reflectHyperconnected, fun h ↦
  or_iff_not_imp_left.mpr (fun hn ↦ by
  have : Infinite X := ⟨hn⟩; exact TopologyByExample.CofinitePoint.hyperconnected)⟩
status: lean
lean: TopologyByExample.CofinitePoint.reflectHyperconnected
---
## Statement

If the [cofinite-point extension](../operators/cofinite-point.md) $E(X)$
is [hyperconnected](../properties/hyperconnected.md), then so is $X$.
The converse holds when $X$ is [infinite](../properties/finite.md).

## Proof

Every open set of $X$ is open in $E(X)$, so hyperconnectedness passes
to $X$. If $X$ is infinite, every open neighbourhood of the new point
meets $X$ since it omits only finitely many original points. Thus any
two nonempty open sets have nonempty open traces on $X$, which meet
when $X$ is hyperconnected. $\blacksquare$
