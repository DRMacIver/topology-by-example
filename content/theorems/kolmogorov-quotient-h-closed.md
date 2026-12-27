---
name: H-closed Kolmogorov quotients
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~result.h-closed, arg1.r1]
  - [~result.h-closed, arg1.quasi-h-closed]
  - [~arg1.r1, ~arg1.quasi-h-closed, result.h-closed]
status: lean
lean: TopologyByExample.KolmogorovQuotient.hClosed_iff
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.KolmogorovQuotient.hClosed_iff.mp h).1,
   fun h ↦ (TopologyByExample.KolmogorovQuotient.hClosed_iff.mp h).2,
   fun h₁ h₂ ↦ TopologyByExample.KolmogorovQuotient.hClosed_iff.mpr ⟨h₁, h₂⟩⟩
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$ is
[H-closed](../properties/h-closed.md) if and only if $X$ is both
[R₁](../properties/r1.md) and [quasi-H-closed](../properties/quasi-h-closed.md).

## Proof

The quotient is [Hausdorff](kolmogorov-quotient-r1.md) precisely when $X$ is R₁.
It is [quasi-H-closed](kolmogorov-quotient-quasi-h-closed.md) precisely when $X$ is.
Combining the two equivalences gives the assertion. $\blacksquare$
