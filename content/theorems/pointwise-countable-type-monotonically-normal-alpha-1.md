---
name: '$\alpha_1$ in monotonically normal spaces of pointwise countable type'
kind: implication
hypotheses: [monotonically-normal, pointwise-countable-type]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.selection_of_monotone_type
lean_proof: >-
  (@TopologyByExample.Alpha.selection_of_monotone_type X t h1 h2).1
---
## Statement

Every [monotonically normal](../properties/monotonically-normal.md)
space of [pointwise countable type](../properties/pointwise-countable-type.md)
has [$\alpha_1$](../properties/alpha-1.md).

## Proof

Apply the [selection theorem for a monotonically normal
image](pointwise-countable-type-monotonically-normal-image.md)
to the identity map. $\blacksquare$
