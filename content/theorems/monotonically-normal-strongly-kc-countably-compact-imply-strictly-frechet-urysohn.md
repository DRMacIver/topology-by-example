---
name: 'Countably compact strongly KC monotonically normal spaces are strictly Fréchet–Urysohn'
kind: implication
hypotheses: [monotonically-normal, strongly-kc, countably-compact]
conclusion: strictly-frechet-urysohn
status: lean
lean: TopologyByExample.MonotoneContraction.strict
---
## Statement

[Countably compact](../properties/countably-compact.md)
[strongly KC](../properties/strongly-kc.md)
[monotonically normal](../properties/monotonically-normal.md) spaces
are [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

The whole space is a countably compact neighbourhood of each point.
Apply the [neighbourhood selection theorem](monotone-normality-countably-compact-neighbourhood-selection.md)
to the identity map. $\blacksquare$
