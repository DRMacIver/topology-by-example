---
name: 'Sequentiality of hereditarily paracompact compactly generated spaces of countable dimension'
kind: implication
hypotheses: [hereditarily-paracompact, k2-space, countable-dimensional]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRadialLayers.sequential_hp_dimensional
---
## Statement

Let $X$ be [hereditarily paracompact](../properties/hereditarily-paracompact.md)
and [compactly generated](../properties/k2-space.md).
If $X$ is [countable-dimensional](../properties/countable-dimensional.md),
then $X$ is [sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed in $X$. Hereditary paracompactness
gives the [compact intersection and subsequence properties](hereditary-compact-tests-sequences.md).
The [compact test](compact-tests-countable-dimension.md) now shows
that $A$ is closed. $\blacksquare$
