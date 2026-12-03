---
name: Indiscrete tail blow-ups are not strongly connected
kind: transfer
operator: indiscrete-tail-blowup
clauses:
  - [~arg1.has-closed-point, ~result.strongly-connected]
status: lean
lean: TopologyByExample.IndiscreteTailBlowUp.not_stronglyConnectedSpace
lean_proof: "fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.not_stronglyConnectedSpace h"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md),
the [indiscrete tail blow-up](../operators/indiscrete-tail-blowup.md) of $X$ is not
[strongly connected](../properties/strongly-connected.md).

## Proof

The attached interval or circle admits a nonconstant continuous real function that extends constantly over $X$ and pulls back along the blow-up retraction.
