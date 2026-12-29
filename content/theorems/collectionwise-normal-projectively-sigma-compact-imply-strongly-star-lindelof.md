---
name: Collectionwise normal projectively σ-compact spaces are strongly star-Lindelöf
kind: implication
hypotheses: [collectionwise-normal, projectively-sigma-compact]
conclusion: strongly-star-lindelof
status: lean
lean: TopologyByExample.StarCover.StronglyStarLindelof.of_collectionwiseNormal_projectivelySigmaCompact
---
## Statement

Every [collectionwise normal](../properties/collectionwise-normal.md)
[projectively σ-compact](../properties/projectively-sigma-compact.md)
space is [strongly star-Lindelöf](../properties/strongly-star-lindelof.md).

## Proof

Given an open cover, choose a [set $D$ with full star](separated-star-selection.md)
meeting each cover member at most once. Its singleton closures form a
[discrete family](discrete-closures-of-separated-set.md) of nonempty
closed sets, so a [closed $G_\delta$ subspace maps onto $D$](collectionwise-normal-discrete-family-closed-gdelta-surjection.md)
by a locally constant map. Give $D$ the discrete topology, for which
this map is continuous.

The space is [normal](collectionwise-normal-implies-normal.md), so
projective σ-compactness passes to the
[closed $G_\delta$ subspace](projective-closed-gdelta-normal.md)
and then to its [continuous image](projective-selection-continuous-images.md).
Thus $D$ is [countable](projectively-sigma-compact-discrete-implies-countable.md).
$\blacksquare$
