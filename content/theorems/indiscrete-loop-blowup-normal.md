---
name: Indiscrete loop blow-ups and normal
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.normal, result.normal]
  - [~arg1.has-closed-point, ~result.normal, arg1.normal]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.normalSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.normalSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.normalSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md),
the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) of $X$ is
[normal](../properties/normal.md) if and only if $X$ is normal.

## Proof

The unit interval and circle are normal, the closed-point wedge preserves and reflects normality, and every closed set of the blow-up is saturated under the retraction, so disjoint closed sets separate if and only if their projections separate.
