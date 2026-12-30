---
name: 'Weakly locally compact strongly KC monotonically normal spaces have property $\alpha_1$'
kind: implication
hypotheses: [monotonically-normal, strongly-kc, weakly-locally-compact]
conclusion: alpha-1
status: lean
lean: TopologyByExample.MonotoneContraction.alphaOne_of_local
---
## Statement

[Weakly locally compact](../properties/weakly-locally-compact.md)
[strongly KC](../properties/strongly-kc.md)
[monotonically normal](../properties/monotonically-normal.md) spaces
have [property $\alpha_1$](../properties/alpha-1.md).

## Proof

Every point has a compact neighbourhood, which is countably compact.
Apply the [neighbourhood selection theorem](monotone-normality-countably-compact-neighbourhood-selection.md)
to the identity map. $\blacksquare$
