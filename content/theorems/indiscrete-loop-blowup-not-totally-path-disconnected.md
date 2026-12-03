---
name: Indiscrete loop blow-ups are not totally path disconnected
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~result.totally-path-disconnected]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.not_totallyPathDisconnectedSpace
lean_proof: "fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.not_totallyPathDisconnectedSpace h"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md),
the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) of $X$ is not
[totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

The embedded copy of the attached interval or circle contains distinct points joined by a path.
