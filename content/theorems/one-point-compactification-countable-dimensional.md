---
name: One-point compactifications and countable dimensionality
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.countable-dimensional, result.countable-dimensional]
  - [~result.countable-dimensional, arg1.countable-dimensional]
status: lean
lean: TopologyByExample.PolishSpaces.onePoint_countableDimensional_iff
lean_proof: "⟨fun h ↦ TopologyByExample.PolishSpaces.onePoint_countableDimensional_iff.mpr h, fun h ↦ TopologyByExample.PolishSpaces.onePoint_countableDimensional_iff.mp h⟩"
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md) $X^*$ is [countable-dimensional](../properties/countable-dimensional.md) if and only if $X$ is.

## Proof

Adjoining the zero-dimensional singleton $\{\infty\}$ preserves countable unions of zero-dimensional subspaces, and countable dimensionality is hereditary. $\blacksquare$
