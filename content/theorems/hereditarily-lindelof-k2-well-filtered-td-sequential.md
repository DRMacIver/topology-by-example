---
name: Sequentiality in well-filtered compactly generated $T_D$-spaces
kind: implication
hypotheses: [hereditarily-lindelof, k2-space, well-filtered, t-d]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRadialLayers.sequential_of_wellFiltered_td
---
## Statement

Let $X$ be [compactly generated](../properties/k2-space.md) and
[well-filtered](../properties/well-filtered.md) with
[locally closed singletons](../properties/t-d.md).
If $X$ is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md),
then $X$ is [sequential](../properties/sequential.md).

## Proof

Every sequentially closed set satisfies the
[compact intersection and subsequence conditions](sequentially-closed-compact-intersections.md)
by hereditary Lindelöfness. The closedness criterion for
[well-filtered spaces with locally closed points](compact-tests-well-filtered-td.md)
therefore makes it closed. $\blacksquare$
