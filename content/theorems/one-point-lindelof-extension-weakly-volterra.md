---
name: 'The weak Volterra property of a one-point Lindelöf extension'
kind: transfer
operator: one-point-lindelof-extension
clauses:
  - [~result.weakly-volterra, arg1.countable, arg1.weakly-volterra]
  - [~arg1.countable, result.weakly-volterra]
  - [~arg1.weakly-volterra, result.weakly-volterra]
status: lean
lean: TopologyByExample.LindelofExtension.weaklyVolterra_iff
lean_proof: >-
  ⟨TopologyByExample.LindelofExtension.weaklyVolterra_iff.mp,
  fun h ↦ TopologyByExample.LindelofExtension.weaklyVolterra_iff.mpr (.inl h),
  fun h ↦ TopologyByExample.LindelofExtension.weaklyVolterra_iff.mpr (.inr h)⟩
---
## Statement

The [one-point Lindelöf extension](../operators/one-point-lindelof-extension.md)
$L(X)$ is [weakly Volterra](../properties/weakly-volterra.md) if and only if
$X$ is [countable](../properties/countable.md) or weakly Volterra.

## Proof

If $X$ is countable, then $\infty$ is isolated, so $L(X)$ is
[weakly Volterra](isolated-point-implies-weakly-volterra.md).
Otherwise $X$ is open and dense in the extension, and the
[dense open subspace criterion](dense-open-subspace-weakly-volterra.md)
applies. $\blacksquare$
