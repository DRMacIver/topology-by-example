---
name: Indiscrete loop blow-ups and perfectly normal
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.perfectly-normal, result.perfectly-normal]
  - [~arg1.has-closed-point, ~result.perfectly-normal, arg1.perfectly-normal]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.perfectlyNormalSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.perfectlyNormalSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.perfectlyNormalSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md),
the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) of $X$ is
[perfectly normal](../properties/perfectly-normal.md) if and only if $X$ is perfectly normal.

## Proof

The unit interval and circle are perfectly normal, the closed-point wedge preserves and reflects perfect normality, and inducing retractions preserve and reflect perfect normality.
