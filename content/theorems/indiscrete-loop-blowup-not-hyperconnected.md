---
name: Indiscrete loop blow-ups are not hyperconnected
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~result.hyperconnected]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.not_preirreducibleSpace
lean_proof: "fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.not_preirreducibleSpace h"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md),
the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) of $X$ is not
[hyperconnected](../properties/hyperconnected.md).

## Proof

Two disjoint nonempty open arcs inside the attached interval or circle pull back to disjoint nonempty open subsets.
