---
name: Indiscrete loop blow-ups and countably metacompact
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.countably-metacompact, result.countably-metacompact]
  - [~arg1.has-closed-point, ~result.countably-metacompact, arg1.countably-metacompact]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.countablyMetacompactSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.countablyMetacompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.countablyMetacompactSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md),
the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) of $X$ is
[countably metacompact](../properties/countably-metacompact.md) if and only if $X$ is countably metacompact.

## Proof

The unit interval and circle are compact hence countably metacompact, the closed-point wedge preserves and reflects countable metacompactness, and saturated open covers of the blow-up correspond bijectively to open covers of its base.
