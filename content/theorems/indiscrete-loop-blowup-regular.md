---
name: Indiscrete loop blow-ups and regular
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.regular, result.regular]
  - [~arg1.has-closed-point, ~result.regular, arg1.regular]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.regularSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.regularSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.regularSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md),
the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) of $X$ is
[regular](../properties/regular.md) if and only if $X$ is regular.

## Proof

The unit interval and circle are regular, the closed-point wedge preserves and reflects regularity, and every open and closed set of the single-point blow-up is saturated under the defining retraction.
