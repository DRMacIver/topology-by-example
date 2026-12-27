---
name: 'Anticompact totally countably compact spaces are finite'
kind: implication
hypotheses: [anticompact, totally-countably-compact]
conclusion: finite
status: lean
lean: TopologyByExample.TotallyCountablyCompactSpace.finite
---
## Statement

An [anticompact](../properties/anticompact.md) and
[totally countably compact](../properties/totally-countably-compact.md)
space is [finite](../properties/finite.md).

## Proof

Otherwise take a sequence of distinct points. Some compact set contains
infinitely many of them, contradicting anticompactness. $\blacksquare$
