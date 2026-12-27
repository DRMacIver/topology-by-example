---
name: 'The weak Volterra property of the open extension'
kind: transfer
operator: open-extension
clauses:
  - [~result.weakly-volterra, arg1.weakly-volterra, arg1.empty-space-property]
  - [~arg1.weakly-volterra, result.weakly-volterra]
  - [~arg1.empty-space-property, result.weakly-volterra]
status: lean
lean: TopologyByExample.OpenExtension.weaklyVolterra_iff
lean_proof: >-
  ⟨TopologyByExample.OpenExtension.weaklyVolterra_iff.mp,
  fun h ↦ TopologyByExample.OpenExtension.weaklyVolterra_iff.mpr (.inl h),
  fun h ↦ TopologyByExample.OpenExtension.weaklyVolterra_iff.mpr (.inr h)⟩
---
## Statement

The [open extension](../operators/open-extension.md) of $X$ is
[weakly Volterra](../properties/weakly-volterra.md) if and only if
$X$ is weakly Volterra or [empty](../properties/empty-space-property.md).

## Proof

A nonempty $X$ is a [dense open subspace](dense-open-subspace-weakly-volterra.md)
of its open extension. For empty $X$ the extension consists of a
single isolated point, which lies in every dense set. $\blacksquare$
