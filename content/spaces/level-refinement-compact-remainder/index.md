---
name: Level refinement of βℕ with distinct principal heights and bounded free heights
family: level-refinements
hypothesis: [distinct-principals, bounded-remainder]
hypothesis_phrase: '$h$ is injective on the principal ultrafilters and bounded on the free ultrafilters'
witness:
  h: TopologyByExample.LevelRefinement.Beta.principalHeight
witness_proofs:
  distinct-principals: TopologyByExample.LevelRefinement.Beta.principalHeight_injective
  bounded-remainder: TopologyByExample.LevelRefinement.Beta.principalHeight_bounded
example: 'height $n$ at $\hat n$ and zero on the free ultrafilters'
example_name: 'the level refinement with the principal point $\hat n$ at level $n$ and the remainder at zero'
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.LevelRefinements
forms:
  subject: 'a level refinement of $\beta\mathbb N$ with distinct principal heights and bounded free heights'
---
## Definition

In the [level refinement](../../families/level-refinements/index.md) $X_h$,
take distinct heights on the principal ultrafilters and bounded heights
on the free ones. For example, put $\hat n$ at level $n$ and every
free ultrafilter at level zero.

## Description

The free ultrafilters form an
[open subspace](../../families/level-refinements/results/open-remainder.md)
with their [ordinary compact topology](../../families/level-refinements/results/compact-remainder.md).
This subspace is also closed, since the space is
[Hausdorff](../../families/level-refinements/values/t2.md).
The other points are [isolated](../../families/level-refinements/results/isolated.md).
Thus $X_h$ is the disjoint sum of the
[Stone–Čech remainder](../stone-cech-remainder/index.md) and a countably
infinite discrete space. Every point has a
[compact neighbourhood](../../families/level-refinements/values/weakly-locally-compact.md),
although the whole space is [not compact](../../families/level-refinements/values/not-compact.md).
