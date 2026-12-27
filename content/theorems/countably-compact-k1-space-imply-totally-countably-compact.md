---
name: 'Countably compact $k_1$-spaces are totally countably compact'
kind: implication
hypotheses: [k1-space, countably-compact]
conclusion: totally-countably-compact
status: lean
lean: TopologyByExample.TotallyCountablyCompactSpace.of_compactlyCoherent
---
## Statement

A [countably compact](../properties/countably-compact.md)
[$k_1$-space](../properties/k1-space.md) is
[totally countably compact](../properties/totally-countably-compact.md).

## Proof

Every sequence has a cluster point by countable compactness. Thus it
has a [subsequence contained in a compact set](k1-space-clustering-sequence-compact.md). $\blacksquare$
