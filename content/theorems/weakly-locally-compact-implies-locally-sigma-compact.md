---
name: "Compact neighbourhoods give local σ-compactness"
kind: implication
hypotheses: [weakly-locally-compact]
conclusion: locally-sigma-compact
status: lean
lean: TopologyByExample.LocallySigmaCompactSpace.of_weaklyLocallyCompact
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
space is [locally σ-compact](../properties/locally-sigma-compact.md).

## Proof

Take a compact neighbourhood at each point. A single compact set
is already a countable union of compact sets. $\blacksquare$
