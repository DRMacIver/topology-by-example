---
name: Indiscrete tail blow-ups and path connected
kind: transfer
operator: indiscrete-tail-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.path-connected, result.path-connected]
  - [~arg1.has-closed-point, ~result.path-connected, arg1.path-connected]
status: lean
lean: TopologyByExample.IndiscreteTailBlowUp.pathPreconnectedSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.pathPreconnectedSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.pathPreconnectedSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md),
the [indiscrete tail blow-up](../operators/indiscrete-tail-blowup.md) of $X$ is
[path connected](../properties/path-connected.md) if and only if $X$ is path connected.

## Proof

The unit interval and circle are path connected, the closed-point wedge preserves and reflects path connectedness, and every path in the base lifts to the blow-up between any chosen preimages of its endpoints.
