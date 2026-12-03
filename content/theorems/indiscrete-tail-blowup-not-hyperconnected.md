---
name: Indiscrete tail blow-ups are not hyperconnected
kind: transfer
operator: indiscrete-tail-blowup
clauses:
  - [~arg1.has-closed-point, ~result.hyperconnected]
status: lean
lean: TopologyByExample.IndiscreteTailBlowUp.not_preirreducibleSpace
lean_proof: "fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.not_preirreducibleSpace h"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md),
the [indiscrete tail blow-up](../operators/indiscrete-tail-blowup.md) of $X$ is not
[hyperconnected](../properties/hyperconnected.md).

## Proof

Two disjoint nonempty open arcs inside the attached interval or circle pull back to disjoint nonempty open subsets.
