---
name: 'Sequentiality of hereditarily paracompact compactly generated spaces with a countable dispersion set'
kind: implication
hypotheses: [hereditarily-paracompact, k2-space, has-countable-dispersion-set]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRadialLayers.sequential_hp_dispersion
---
## Statement

Let $X$ be [hereditarily paracompact](../properties/hereditarily-paracompact.md)
and [compactly generated](../properties/k2-space.md).
If $X$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md),
then $X$ is [sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed in $X$. Hereditary paracompactness
gives the [compact intersection and subsequence properties](hereditary-compact-tests-sequences.md).
The [compact test](compact-tests-countable-dispersion.md) now shows
that $A$ is closed. $\blacksquare$
