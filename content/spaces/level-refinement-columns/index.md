---
name: Level refinement of βℕ with bounded free heights and infinitely many large levels
family: level-refinements
hypothesis: [bounded-remainder, many-large-levels]
hypothesis_phrase: 'the free heights are bounded and infinitely many levels each contain infinitely many principals'
witness:
  h: TopologyByExample.LevelRefinement.Beta.columnHeight
witness_proofs:
  bounded-remainder: TopologyByExample.LevelRefinement.Beta.columnHeight_bounded
  many-large-levels: TopologyByExample.LevelRefinement.Beta.columnHeight_large
example: 'the first coordinate of a pairing of $\mathbb N$ with $\mathbb N^2$ on principal points and zero on free points'
example_name: 'the level refinement of $\beta\mathbb N$ by columns'
order: 4
construction: base
lean:
  module: TopologyByExample.Spaces.LevelRefinements
forms:
  subject: 'a level refinement of $\beta\mathbb N$ with bounded free heights and infinitely many large levels'
---
## Definition

In the [level refinement](../../families/level-refinements/index.md) $X_h$,
suppose the heights of free ultrafilters are bounded and infinitely many
levels are *large*, meaning they contain infinitely many principal
ultrafilters each. For example, identify $\mathbb N$ with $\mathbb N^2$,
give the principal point indexed by $(m,n)$ height $m$ and give all
free points height zero.

## Description

The free ultrafilters retain their
[ordinary compact topology](../../families/level-refinements/results/compact-remainder.md).
Adjoining the principal points up to each successive height gives
[compact Hausdorff sets testing closedness](../../families/level-refinements/values/k-omega-3-space.md).
Yet some points [lack compact neighbourhoods](../../families/level-refinements/values/not-weakly-locally-compact.md).
The space is [zero-dimensional](../../families/level-refinements/values/zero-dimensional.md)
and [fails the countable chain condition](../../families/level-refinements/values/not-countable-chain-condition.md).
