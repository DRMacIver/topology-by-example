---
name: Indiscrete loop blow-ups and locally connected
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.locally-connected, result.locally-connected]
  - [~arg1.has-closed-point, ~result.locally-connected, arg1.locally-connected]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.locallyConnectedSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.locallyConnectedSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.locallyConnectedSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md),
the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) of $X$ is
[locally connected](../properties/locally-connected.md) if and only if $X$ is locally connected.

## Proof

The unit interval and circle are locally connected, the closed-point wedge preserves and reflects local connectedness, and preimages of connected neighbourhoods under the blow-up retraction remain connected neighbourhoods.
