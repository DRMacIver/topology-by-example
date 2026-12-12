---
name: Compact neighbourhoods in nonempty spaces
kind: implication
hypotheses: [weakly-locally-compact]
conditions: [nonempty]
conclusion: ~nowhere-locally-compact
status: lean
lean: TopologyByExample.not_nowhere_of_weaklyLocallyCompact
---
## Statement

A nonempty [weakly locally compact](../properties/weakly-locally-compact.md) space cannot be [nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

Choose any point and a compact neighbourhood of it. The interior of this compact set contains the chosen point. $\blacksquare$
