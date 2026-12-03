---
name: Indiscrete loop blow-ups are not biconnected
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~result.biconnected]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.not_biconnectedSpace
lean_proof: "fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.not_biconnectedSpace h"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md),
the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) of $X$ is not
[biconnected](../properties/biconnected.md).

## Proof

Two disjoint closed subarcs inside the attached interval or circle map to two disjoint nondegenerate connected subsets.
