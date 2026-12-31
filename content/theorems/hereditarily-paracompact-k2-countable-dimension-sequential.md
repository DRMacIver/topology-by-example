---
name: 'Sequentiality of hereditarily paracompact $k_2$-spaces in countable dimension'
kind: implication
hypotheses: [hereditarily-paracompact, k2-space, countable-dimensional]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRadialLayers.sequential_hp_of_countableDimensional
---
## Statement

A [hereditarily paracompact](../properties/hereditarily-paracompact.md),
[$k_2$-space](../properties/k2-space.md) with
[countable dimension](../properties/countable-dimensional.md)
is [sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed. By [hereditary paracompactness](hereditarily-paracompact-compact-intersections.md),
$A$ meets each compact subset in a compact set, and every sequence
in $A$ has a subsequence with all its cluster points in $A$.
The [closedness criterion](compact-tests-countable-dimension.md)
therefore gives that $A$ is closed. $\blacksquare$
