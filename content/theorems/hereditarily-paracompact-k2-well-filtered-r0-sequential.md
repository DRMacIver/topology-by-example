---
name: 'Sequentiality of hereditarily paracompact $k_2$-spaces that are well-filtered and $R_0$'
kind: implication
hypotheses: [hereditarily-paracompact, k2-space, well-filtered, r0]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRadialLayers.sequential_hp_of_wellFiltered_r0
---
## Statement

A [hereditarily paracompact](../properties/hereditarily-paracompact.md),
[well-filtered](../properties/well-filtered.md)
[$k_2$-space](../properties/k2-space.md) with
[the $R_0$ property](../properties/r0.md)
is [sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed. By [hereditary paracompactness](hereditarily-paracompact-compact-intersections.md),
$A$ meets each compact subset in a compact set.
The [closedness criterion](compact-tests-well-filtered-r0.md)
therefore gives that $A$ is closed. $\blacksquare$
