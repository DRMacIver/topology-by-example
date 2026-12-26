---
name: 'An almost P-space with $G_\delta$ points is discrete'
kind: implication
hypotheses: [almost-p-space, gdelta-points]
conclusion: discrete
status: lean
lean: TopologyByExample.AlmostPSpace.discrete
---
## Statement

An [almost P-space](../properties/almost-p-space.md) with
[$G_\delta$ points](../properties/gdelta-points.md) is
[discrete](../properties/discrete.md).

## Proof

Each singleton is a nonempty $G_\delta$ set. Its interior must be
nonempty, so the singleton is open. $\blacksquare$
