---
name: Splitting refinement of βℕ with distinct principal heights
family: level-refinements
hypothesis: [splitting, distinct-principals]
hypothesis_phrase: '$h$ is splitting and injective on the principal ultrafilters'
witness:
  h: 'TopologyByExample.LevelRefinement.Beta.height id'
witness_proofs:
  splitting: 'TopologyByExample.LevelRefinement.Beta.splits_height id'
  distinct-principals: TopologyByExample.LevelRefinement.Beta.distinct_height
example: 'the splitting function $h_f$ for $f(n)=n$'
example_name: 'the splitting refinement of $\beta\mathbb N$ with the principal point $\hat n$ at level $n$'
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.LevelRefinements
forms:
  subject: 'a splitting refinement of $\beta\mathbb N$ with distinct principal heights'
---
## Definition

In the [level refinement](../../families/level-refinements/index.md) $X_h$,
suppose $h$ takes infinitely many values on each infinite closed set
of $\beta\mathbb N$ and takes distinct values on the principal
ultrafilters. For example, take the
[splitting function $h_f$](../../families/level-refinements/results/splitting-heights.md)
with $f(n)=n$.

## Description

The free ultrafilters form an
[open subspace](../../families/level-refinements/results/open-remainder.md).
The space fails the
[countable chain condition](../../families/level-refinements/values/not-countable-chain-condition.md),
[extremal disconnectedness](../../families/level-refinements/values/not-extremally-disconnected.md)
and [semiregularity](../../families/level-refinements/values/not-semiregular.md).

It is [metacompact](../../families/level-refinements/values/metacompact.md)
and [Markov $k$-Menger](../../families/level-refinements/values/markov-k-menger.md),
but [not $k$-Rothberger](../../families/level-refinements/values/not-k-rothberger.md).
