---
name: 'A generic point gives strong star-compactness'
kind: implication
hypotheses: [has-generic-point]
conclusion: strongly-star-compact
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.of_generic
---
## Statement

Every space with a [generic point](../properties/has-generic-point.md)
is [strongly star-compact](../properties/strongly-star-compact.md).

## Proof

The generic point forms a [finite dense set](finite-dense-implies-strongly-star-compact.md). $\blacksquare$
