---
name: Sequentiality in compactly generated spaces of countable dimension
kind: implication
hypotheses: [hereditarily-lindelof, k2-space, countable-dimensional]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRadialLayers.sequential_of_countableDimensional
---
## Statement

Let $X$ be [compactly generated](../properties/k2-space.md) and
[countable-dimensional](../properties/countable-dimensional.md).
If $X$ is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md),
then $X$ is [sequential](../properties/sequential.md).

## Proof

Every sequentially closed set satisfies the
[compact intersection and subsequence conditions](sequentially-closed-compact-intersections.md)
by hereditary Lindelöfness. The closedness criterion for
[countable dimension](compact-tests-countable-dimension.md)
therefore makes it closed. $\blacksquare$
