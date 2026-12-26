---
name: Splitting refinement of βℕ with bounded principal heights
family: level-refinements
hypothesis: [splitting, bounded-principals]
hypothesis_phrase: '$h$ is splitting and bounded on the principal ultrafilters'
witness:
  h: 'TopologyByExample.LevelRefinement.Beta.height (fun _ ↦ 0)'
witness_proofs:
  splitting: 'TopologyByExample.LevelRefinement.Beta.splits_height (fun _ ↦ 0)'
  bounded-principals: TopologyByExample.LevelRefinement.Beta.dense_height
example: 'the splitting function $h_f$ for $f(n)=0$'
example_name: 'the splitting refinement of $\beta\mathbb N$ with the principal points at level zero'
order: 1
construction: base
lean:
  module: TopologyByExample.Spaces.LevelRefinements
forms:
  subject: 'a splitting refinement of $\beta\mathbb N$ with bounded principal heights'
---
## Definition

In the [level refinement](../../families/level-refinements/index.md) $X_h$,
suppose $h$ takes infinitely many values on each infinite closed set
of $\beta\mathbb N$, but only finitely many values on the principal
ultrafilters. For example, take the
[splitting function $h_f$](../../families/level-refinements/results/splitting-heights.md)
with $f(n)=0$ for every $n$.

## Description

The principal ultrafilters form a
[countable dense set](../../families/level-refinements/values/separable.md).
The space is
[extremally disconnected](../../families/level-refinements/values/extremally-disconnected.md)
and [Hausdorff](../../families/level-refinements/values/t2.md),
but [not semiregular](../../families/level-refinements/values/not-semiregular.md).

It is [metacompact](../../families/level-refinements/values/metacompact.md)
and [Markov $k$-Menger](../../families/level-refinements/values/markov-k-menger.md)
while [failing $k$-Rothberger selection](../../families/level-refinements/values/not-k-rothberger.md).
The [initial segments of the levels](../../theorems/level-ideal-cofinality.md)
are cofinal among relatively compact sets, but
[no countable family of compact sets is cofinal](../../families/level-refinements/values/not-hemicompact.md).
