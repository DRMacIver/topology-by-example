---
name: 'Isolated points of a one-point Lindelöf extension'
kind: transfer
operator: one-point-lindelof-extension
clauses:
  - [~result.has-isolated-point, arg1.countable, arg1.has-isolated-point]
  - [~arg1.countable, result.has-isolated-point]
  - [~arg1.has-isolated-point, result.has-isolated-point]
status: lean
lean: TopologyByExample.LindelofExtension.isolated_iff
lean_proof: >-
  ⟨TopologyByExample.LindelofExtension.isolated_iff.mp,
  fun h ↦ TopologyByExample.LindelofExtension.isolated_iff.mpr (.inl h),
  fun h ↦ TopologyByExample.LindelofExtension.isolated_iff.mpr (.inr h)⟩
---
## Statement

The [one-point Lindelöf extension](../operators/one-point-lindelof-extension.md) $L(X)$
has an [isolated point](../properties/has-isolated-point.md) if and only if
$X$ is [countable](../properties/countable.md) or has an isolated point.

## Proof

The new point is isolated exactly when its complement $X$ is countable.
An old point is isolated in the extension exactly when it is isolated in $X$,
since $X$ is open. $\blacksquare$
