---
name: The projective γ property and a functionally countable summand
kind: transfer
operator: sum
clauses:
  - [~result.projectively-gamma, arg1.projectively-gamma]
  - [~arg1.projectively-gamma, ~arg2.functionally-countable, result.projectively-gamma]
exchange: true
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.Projectively.gamma_stable.summands h).1,
  fun h k ↦ TopologyByExample.Projectively.gamma_stable.sum_functionallyCountable h k⟩
status: lean
lean: TopologyByExample.Projectively.Stable.sum_functionallyCountable
---
## Statement

If $X\sqcup Y$ is [projectively γ](../properties/projectively-gamma.md), so is each summand.
Conversely, if $X$ is projectively γ and $Y$ is [functionally countable](../properties/functionally-countable.md),
then $X\sqcup Y$ is projectively γ. The same holds with $X$ and $Y$ exchanged.

## Proof

A nonempty summand is a retract of the sum and
[continuous images preserve the property](projective-selection-continuous-images.md).
The empty summand satisfies it directly.

For the converse, a continuous map to a separable metrizable space
takes $X$ onto a γ-subspace. The image of $Y$ is
[countable](functionally-countable-metrizable-images.md), so it
contributes only a countable remainder. Adding this remainder
[preserves the γ property](countable-remainders-gamma-space.md). $\blacksquare$
