---
name: 'Sequentiality of hereditarily paracompact $k_2$-spaces that are well-filtered and $T_D$'
kind: implication
hypotheses: [hereditarily-paracompact, k2-space, well-filtered, t-d]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRadialLayers.sequential_hp_of_wellFiltered_td
---
## Statement

A [hereditarily paracompact](../properties/hereditarily-paracompact.md),
[well-filtered](../properties/well-filtered.md)
[$k_2$-space](../properties/k2-space.md) with
[locally closed points](../properties/t-d.md)
is [sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed. By [hereditary paracompactness](hereditarily-paracompact-compact-intersections.md),
$A$ meets each compact subset in a compact set, and every sequence
in $A$ has a subsequence with all its cluster points in $A$.
The [closedness criterion](compact-tests-well-filtered-td.md)
therefore gives that $A$ is closed. $\blacksquare$
