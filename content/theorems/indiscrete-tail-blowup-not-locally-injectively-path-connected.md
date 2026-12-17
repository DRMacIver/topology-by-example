---
name: Indiscrete tail blow-ups are not locally injectively path connected
kind: transfer
operator: indiscrete-tail-blowup
clauses:
  - [~arg1.has-closed-point, ~result.locally-injectively-path-connected]
status: lean
lean: TopologyByExample.IndiscreteTailBlowUp.not_locallyInjectivelyPathConnectedSpace
lean_proof: "fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.not_locallyInjectivelyPathConnectedSpace h"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md),
the [indiscrete tail blow-up](../operators/indiscrete-tail-blowup.md) of $X$ is not
[locally injectively path connected](../properties/locally-injectively-path-connected.md).

## Proof

Any open neighbourhood of one copy of the blown-up point automatically contains the other copy; restricting to a small neighbourhood of the blown-up point inside the attached interval or semicircle, the intermediate value theorem forces any continuous path joining the two copies to hit an intermediate value twice, so no injective path can stay inside the neighbourhood.
