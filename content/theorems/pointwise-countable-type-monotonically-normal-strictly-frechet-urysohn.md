---
name: 'Strict Fréchet selection in monotonically normal spaces of pointwise countable type and countable tightness'
kind: implication
hypotheses: [monotonically-normal, pointwise-countable-type, countable-tightness]
conclusion: strictly-frechet-urysohn
status: lean
lean: TopologyByExample.Alpha.selection_of_monotone_type
lean_proof: >-
  (@TopologyByExample.Alpha.selection_of_monotone_type X t h1 h2).2 h3
---
## Statement

Every [monotonically normal](../properties/monotonically-normal.md)
space of [pointwise countable type](../properties/pointwise-countable-type.md)
and [countable tightness](../properties/countable-tightness.md) is
[strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

Apply the [selection theorem for a monotonically normal
image](pointwise-countable-type-monotonically-normal-image.md)
to the identity map. $\blacksquare$
