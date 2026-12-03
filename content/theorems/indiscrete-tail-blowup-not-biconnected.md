---
name: Indiscrete tail blow-ups are not biconnected
kind: transfer
operator: indiscrete-tail-blowup
clauses:
  - [~arg1.has-closed-point, ~result.biconnected]
status: lean
lean: TopologyByExample.IndiscreteTailBlowUp.not_biconnectedSpace
lean_proof: "fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.not_biconnectedSpace h"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md),
the [indiscrete tail blow-up](../operators/indiscrete-tail-blowup.md) of $X$ is not
[biconnected](../properties/biconnected.md).

## Proof

Two disjoint closed subarcs inside the attached interval or circle map to two disjoint nondegenerate connected subsets.
