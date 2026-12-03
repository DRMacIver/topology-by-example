---
name: Indiscrete loop blow-ups and locally path connected
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.locally-path-connected, result.locally-path-connected]
  - [~arg1.has-closed-point, ~result.locally-path-connected, arg1.locally-path-connected]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.locallyPathConnectedSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.locallyPathConnectedSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.locallyPathConnectedSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md),
the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) of $X$ is
[locally path connected](../properties/locally-path-connected.md) if and only if $X$ is locally path connected.

## Proof

The unit interval and circle are locally path connected, the closed-point wedge preserves and reflects local path connectedness, and preimages of path-connected neighbourhoods under the blow-up retraction remain path-connected neighbourhoods.
