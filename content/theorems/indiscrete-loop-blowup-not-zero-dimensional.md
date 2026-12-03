---
name: Indiscrete loop blow-ups are not zero-dimensional
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~result.zero-dimensional]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.not_zeroDimensionalSpace
lean_proof: "fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.not_zeroDimensionalSpace h"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md),
the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) of $X$ is not
[zero-dimensional](../properties/zero-dimensional.md).

## Proof

The space contains an embedded copy of a nontrivial connected interval or circle, which is not zero-dimensional.
