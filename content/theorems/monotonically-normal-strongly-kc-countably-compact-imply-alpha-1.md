---
name: 'Countably compact strongly KC monotonically normal spaces have property $\alpha_1$'
kind: implication
hypotheses: [monotonically-normal, strongly-kc, countably-compact]
conclusion: alpha-1
status: lean
lean: TopologyByExample.MonotoneContraction.alphaOne
---
## Statement

[Countably compact](../properties/countably-compact.md)
[strongly KC](../properties/strongly-kc.md)
[monotonically normal](../properties/monotonically-normal.md) spaces
have [property $\alpha_1$](../properties/alpha-1.md).

## Proof

The whole space is a countably compact neighbourhood of each point.
Apply the [neighbourhood selection theorem](monotone-normality-countably-compact-neighbourhood-selection.md)
to the identity map. $\blacksquare$
