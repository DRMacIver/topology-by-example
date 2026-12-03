---
name: Indiscrete loop blow-ups and completely regular
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.completely-regular, result.completely-regular]
  - [~arg1.has-closed-point, ~result.completely-regular, arg1.completely-regular]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.completelyRegularSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.completelyRegularSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.completelyRegularSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md),
the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) of $X$ is
[completely regular](../properties/completely-regular.md) if and only if $X$ is completely regular.

## Proof

The unit interval and circle are completely regular, the closed-point wedge preserves and reflects complete regularity, and pulling back along the inducing retraction preserves and reflects complete regularity.
