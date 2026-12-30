---
name: A compression by clopen coordinates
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
discrete two-point space. The product of the functions is a
continuous injection into a countable product of two-point
spaces. This product is separable metrizable. Pull back its
topology to the domain. $\blacksquare$
