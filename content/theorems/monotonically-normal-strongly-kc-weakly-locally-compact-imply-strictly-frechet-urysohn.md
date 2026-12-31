---
name: 'Weakly locally compact strongly KC monotonically normal spaces are strictly Fréchet–Urysohn'
kind: implication
hypotheses: [monotonically-normal, strongly-kc, weakly-locally-compact]
conclusion: strictly-frechet-urysohn
status: lean
lean: TopologyByExample.MonotoneContraction.strict_of_local
---
## Statement

[Weakly locally compact](../properties/weakly-locally-compact.md)
[strongly KC](../properties/strongly-kc.md)
[monotonically normal](../properties/monotonically-normal.md) spaces
are [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

Every point has a compact neighbourhood, which is countably compact.
Apply the [neighbourhood selection theorem](monotone-normality-countably-compact-neighbourhood-selection.md)
to the identity map. $\blacksquare$
