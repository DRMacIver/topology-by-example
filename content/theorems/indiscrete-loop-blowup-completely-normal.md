---
name: Indiscrete loop blow-ups and completely normal
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.completely-normal, result.completely-normal]
  - [~arg1.has-closed-point, ~result.completely-normal, arg1.completely-normal]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.completelyNormalSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.completelyNormalSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.completelyNormalSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md),
the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) of $X$ is
[completely normal](../properties/completely-normal.md) if and only if $X$ is completely normal.

## Proof

The unit interval and circle are completely normal, the closed-point wedge preserves and reflects complete normality, and inducing retractions preserve and reflect complete normality.
