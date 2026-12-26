---
name: Projectively Rothberger countable powers
kind: transfer
operator: countable-power
clauses:
  - [~arg1.strongly-connected, result.projectively-rothberger]
  - [~result.projectively-rothberger, arg1.strongly-connected]
lean_proof: >-
  ⟨TopologyByExample.ProjectivelyRothberger.power_iff.mpr,
  TopologyByExample.ProjectivelyRothberger.power_iff.mp⟩
status: lean
lean: TopologyByExample.ProjectivelyRothberger.power_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is
[projectively Rothberger](../properties/projectively-rothberger.md) if
and only if $X$ is [strongly connected](../properties/strongly-connected.md).

## Proof

A projectively Rothberger power is [projectively Menger](projectively-rothberger-implies-projectively-menger.md),
so the power is [pseudocompact](countable-power-projectively-menger.md)
and hence [projectively σ-compact](pseudocompact-implies-projectively-sigma-compact.md).
Together with projective Rothberger selection this gives
[functional countability](projectively-sigma-compact-projectively-rothberger-implies-functionally-countable.md)
of the power. That is [equivalent to strong connectedness](countable-power-functionally-countable.md)
of $X$.

Conversely, functional countability of the power implies that it is
[projectively γ](functionally-countable-implies-projectively-gamma.md)
and therefore [projectively Rothberger](projectively-gamma-implies-projectively-rothberger.md). $\blacksquare$
