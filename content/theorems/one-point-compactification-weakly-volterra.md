---
name: 'The weak Volterra property under one-point compactification'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.weakly-volterra, arg1.weakly-volterra, arg1.compact]
  - [~arg1.weakly-volterra, result.weakly-volterra]
  - [~arg1.compact, result.weakly-volterra]
status: lean
lean: TopologyByExample.WeaklyVolterraSpace.onePoint_iff
lean_proof: >-
  ⟨TopologyByExample.WeaklyVolterraSpace.onePoint_iff.mp,
  fun h ↦ TopologyByExample.WeaklyVolterraSpace.onePoint_iff.mpr (.inl h),
  fun h ↦ TopologyByExample.WeaklyVolterraSpace.onePoint_iff.mpr (.inr h)⟩
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
of $X$ is [weakly Volterra](../properties/weakly-volterra.md) if and only
if $X$ is weakly Volterra or [compact](../properties/compact.md).

## Proof

For compact $X$ the point at infinity is isolated, which
[suffices](isolated-point-implies-weakly-volterra.md). For noncompact $X$
the original space is a [dense open subspace](dense-open-subspace-weakly-volterra.md),
so determines the weak Volterra property. $\blacksquare$
