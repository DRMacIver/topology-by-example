---
name: "Submaximal two-pole extensions"
kind: transfer
operator: two-pole-extension
clauses:
  - [~result.submaximal, arg1.discrete]
  - [~arg1.discrete, result.submaximal]
status: lean
lean: TopologyByExample.TwoPoleExtension.submaximal_iff
lean_proof: "⟨TopologyByExample.TwoPoleExtension.submaximal_iff.mp, TopologyByExample.TwoPoleExtension.submaximal_iff.mpr⟩"
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) of $X$
is [submaximal](../properties/submaximal.md) if and only if $X$ is [discrete](../properties/discrete.md).

## Proof

Submaximality [implies $T_{1/2}$](submaximal-implies-t-half.md),
forcing $X$ to be [discrete](two-pole-extension-t-half.md).
Conversely, over a discrete $X$ every dense set contains
all of $X$ because its points are isolated. Every set
containing $X$ is open. $\blacksquare$
