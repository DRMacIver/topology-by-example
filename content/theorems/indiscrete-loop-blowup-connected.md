---
name: Indiscrete loop blow-ups and connected
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.connected, result.connected]
  - [~arg1.has-closed-point, ~result.connected, arg1.connected]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.preconnectedSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.preconnectedSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.preconnectedSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md),
the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) of $X$ is
[connected](../properties/connected.md) if and only if $X$ is connected.

## Proof

The unit interval and circle are connected, the closed-point wedge preserves and reflects connectedness, and the blow-up has the same clopen sets as its retraction target.
