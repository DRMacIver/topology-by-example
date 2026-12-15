---
name: 'Euclidean half-space charts give local compactness'
kind: implication
hypotheses: [locally-euclidean-half-space]
conclusion: locally-compact
status: lean
lean: TopologyByExample.LocalModels.compact_of_half
---
## Statement

Every space that is [locally a Euclidean half-space](../properties/locally-euclidean-half-space.md)
is [locally compact](../properties/locally-compact.md).

## Proof

At any point take a chart onto an open subset of a Euclidean
half-space. Small closed balls about the image point, intersected with
the half-space, are compact and form a neighbourhood base. Pull them
back by the chart to get a compact neighbourhood base in the space. $\blacksquare$
