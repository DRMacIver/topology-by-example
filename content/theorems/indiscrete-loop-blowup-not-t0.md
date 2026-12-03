---
name: Indiscrete loop blow-ups are not T₀
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~result.t0]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.not_t0Space
lean_proof: "fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.not_t0Space h"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md),
the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) of $X$ is not
[T₀](../properties/t0.md).

## Proof

The two copies of the blown-up point have identical open neighbourhoods and are therefore topologically indistinguishable.
