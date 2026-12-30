---
name: Totally separated spaces with countably many clopen sets have separable metrizable compressions
kind: implication
hypotheses: [totally-separated, countably-many-clopen-sets]
conclusion: separable-compression
status: lean
lean: TopologyByExample.CountablyManyClopenSets.separableCompression
---
## Statement

Every [totally separated](../properties/totally-separated.md)
space with [countably many clopen sets](../properties/countably-many-clopen-sets.md)
admits a [separable metrizable compression](../properties/separable-compression.md).

## Proof

For each clopen set take its characteristic function into the
discrete two-point space. Together these functions give a continuous
map into a countable product of two-point spaces. It is injective
because clopen sets separate the points. The product is second
countable and metrizable, so every subspace of it is separable and
metrizable. Pull back its topology to the domain. $\blacksquare$
