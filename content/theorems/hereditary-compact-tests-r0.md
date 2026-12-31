---
name: 'Sequentiality of hereditarily paracompact compactly generated well-filtered $R_0$ spaces'
kind: implication
hypotheses: [hereditarily-paracompact, k2-space, well-filtered, r0]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRadialLayers.sequential_hp_r0
---
## Statement

Let $X$ be [hereditarily paracompact](../properties/hereditarily-paracompact.md)
and [compactly generated](../properties/k2-space.md).
If $X$ is [well-filtered](../properties/well-filtered.md) and
[$R_0$](../properties/r0.md),
then $X$ is [sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed in $X$. Hereditary paracompactness
gives the [compact intersection and subsequence properties](hereditary-compact-tests-sequences.md).
The [compact test](compact-tests-well-filtered-r0.md) now shows
that $A$ is closed. $\blacksquare$
