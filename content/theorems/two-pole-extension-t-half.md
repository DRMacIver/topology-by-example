---
name: "$T_{1/2}$ two-pole extensions"
kind: transfer
operator: two-pole-extension
clauses:
  - [~result.t-half, arg1.discrete]
  - [~arg1.discrete, result.t-half]
status: lean
lean: TopologyByExample.TwoPoleExtension.tHalf_iff
lean_proof: "⟨TopologyByExample.TwoPoleExtension.tHalf_iff.mp, TopologyByExample.TwoPoleExtension.tHalf_iff.mpr⟩"
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) of $X$
is [$T_{1/2}$](../properties/t-half.md) if and only if $X$ is [discrete](../properties/discrete.md).

## Proof

Each original singleton has both poles in its closure, so it
must be open under the $T_{1/2}$ axiom. Conversely, if $X$ is
discrete, the original singletons are open in the extension and
each of the two poles is closed. $\blacksquare$
