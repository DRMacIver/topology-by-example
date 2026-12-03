---
name: Indiscrete loop blow-ups are not strongly connected
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~result.strongly-connected]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.not_stronglyConnectedSpace
lean_proof: "fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.not_stronglyConnectedSpace h"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md),
the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) of $X$ is not
[strongly connected](../properties/strongly-connected.md).

## Proof

The attached interval or circle admits a nonconstant continuous real function that extends constantly over $X$ and pulls back along the blow-up retraction.
