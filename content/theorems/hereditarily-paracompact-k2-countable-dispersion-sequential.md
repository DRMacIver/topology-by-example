---
name: 'Sequentiality of hereditarily paracompact $k_2$-spaces with a countable dispersion set'
kind: implication
hypotheses: [hereditarily-paracompact, k2-space, has-countable-dispersion-set]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRadialLayers.sequential_hp_of_dispersion
---
## Statement

A [hereditarily paracompact](../properties/hereditarily-paracompact.md),
[$k_2$-space](../properties/k2-space.md) with
[a countable dispersion set](../properties/has-countable-dispersion-set.md)
is [sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed. By [hereditary paracompactness](hereditarily-paracompact-compact-intersections.md),
$A$ meets each compact subset in a compact set, and every sequence
in $A$ has a subsequence with all its cluster points in $A$.
The [closedness criterion](compact-tests-countable-dispersion.md)
therefore gives that $A$ is closed. $\blacksquare$
