---
name: 'Countably compact monotonically normal spaces have $\alpha_1$'
kind: implication
hypotheses: [monotonically-normal, countably-compact]
conclusion: alpha-1
status: lean
lean: TopologyByExample.AlphaMonotone.alphaOne
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[monotonically normal](../properties/monotonically-normal.md)
space has [$\alpha_1$](../properties/alpha-1.md).

## Proof

The whole space is a countably compact neighbourhood of each point.
Apply the [neighbourhood selection theorem](monotone-normality-local-selection.md)
to the identity map. $\blacksquare$
