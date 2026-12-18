---
name: Isolated points in a one-point compactification
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.has-isolated-point, arg1.has-isolated-point, arg1.compact]
  - [~arg1.has-isolated-point, result.has-isolated-point]
  - [~arg1.compact, result.has-isolated-point]
status: lean
lean: TopologyByExample.hasIsolatedPoint_onePoint_iff
lean_proof: >-
  ⟨TopologyByExample.hasIsolatedPoint_onePoint_iff.mp,
  fun h ↦ TopologyByExample.hasIsolatedPoint_onePoint_iff.mpr (.inl h),
  fun h ↦ TopologyByExample.hasIsolatedPoint_onePoint_iff.mpr (.inr h)⟩
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
of $X$ has an isolated point if and only if $X$ has an isolated point
or $X$ is compact.

## Proof

Since $X$ is an open subspace, a singleton in $X$ is open in the
compactification exactly when it is open in $X$. The singleton of the
new point is open exactly when its complement $X$ is compact.
$\blacksquare$
